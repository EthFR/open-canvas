  ;; Function 8900
  ;; Public source: void (anonymous namespace)::downsample_2_3<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 139
  (func $fn_8900 (type 6) (param i32 i32 i32 i32)
    (local v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 8
      local.get 2
      i32.add
      local.set 9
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
          local.tee 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 9
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 5
          i32.add
          i32.lt_u
          local.get 6
          local.get 8
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.lt_u
          local.get 1
          local.get 6
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 7
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 5
          local.get 2
          local.get 9
          i32.add
          local.set 6
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 10
            i32.const 2
            i32.shl
            local.tee 11
            i32.add
            local.tee 12
            v128.load align=2
            local.tee 4
            local.get 4
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.get 4
            local.get 4
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 9
            local.get 11
            i32.add
            local.tee 13
            v128.load align=2
            local.tee 4
            local.get 4
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 4
            local.get 4
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 8
            local.get 11
            i32.add
            local.tee 11
            v128.load align=2
            local.tee 4
            local.get 4
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.get 4
            local.get 4
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 12
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.get 4
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 13
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 4
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            local.get 11
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.get 4
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 10
            i32.const 8
            i32.add
            local.tee 10
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 7
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 9
        local.set 6
        local.get 8
        local.set 5
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u offset=2
        local.get 6
        i32.load16_u
        local.get 2
        i32.load16_u offset=2
        local.get 2
        i32.load16_u
        i32.add
        i32.add
        i32.add
        local.get 5
        i32.load16_u offset=2
        local.get 5
        i32.load16_u
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.const 3
        i32.shr_u
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 2
        i32.const 4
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
  ;; Function 8901
  ;; Public source: icu::UCharCharacterIterator::last() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3908
  (func $fn_8901 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.store offset=8
    i32.const 65535
    local.set 2
    local.get 0
    i32.load offset=12
    local.get 1
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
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
  ;; Function 8902
  ;; Public source: icu::UCharCharacterIterator::firstPostInc() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3905
  (func $fn_8902 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.store offset=8
    i32.const 65535
    local.set 2
    local.get 0
    i32.load offset=16
    local.get 1
    i32.gt_s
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
  ;; Function 8903
  ;; Public source: icu::UCharCharacterIterator::first() | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3904
  (func $fn_8903 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.store offset=8
    i32.const 65535
    local.set 2
    local.get 0
    i32.load offset=16
    local.get 1
    i32.gt_s
    if (result i32)  ;; label = @1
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
  ;; Function 8904
  ;; Public source: icu::UCharCharacterIterator::clone() const | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3903
  (func $fn_8904 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 24
    call $fn_228
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1818008
      i32.store
      local.get 1
      local.get 0
      v128.load offset=4 align=4
      v128.store offset=4 align=4
      local.get 1
      i32.const 1818148
      i32.store
      local.get 1
      local.get 0
      i32.load offset=20
      i32.store offset=20
    end
    local.get 1)
  ;; Function 8905
  ;; Public source: icu::UCharCharacterIterator::hashCode() const | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3899
  (func $fn_8905 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=4
    call $fn_2455
    local.get 0
    i32.load offset=8
    i32.xor
    local.get 0
    i32.load offset=12
    i32.xor
    local.get 0
    i32.load offset=16
    i32.xor)
  ;; Function 8906
  ;; Public source: icu::UCharCharacterIterator::operator==(icu::ForwardCharacterIterator const&) const | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3898
  (func $fn_8906 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      local.get 1
      i32.load
      i32.const 4
      i32.sub
      i32.load
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load offset=16
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 8907
  ;; Public source: icu::UCharCharacterIterator::getDynamicClassID() const | third_party/externals/icu/source/common/uchriter.cpp | match: exact
  ;; Initial table slot: 3897
  (func $fn_8907 (type 1) (param i32) (result i32)
    i32.const 1856928)
  ;; Function 8908
  ;; Public source: icu::CharacterIterator::first32PostInc() | third_party/externals/icu/source/common/chariter.cpp | match: exact
  ;; Initial table slot: 3894
  (func $fn_8908 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.const 0
    local.get 0
    i32.load
    i32.load offset=96
    call_indirect (type 5)
    drop
    local.get 0
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 1))
  ;; Function 8909
  ;; Public source: icu::CharacterIterator::firstPostInc() | third_party/externals/icu/source/common/chariter.cpp | match: exact
  ;; Initial table slot: 3893
  (func $fn_8909 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.const 0
    local.get 0
    i32.load
    i32.load offset=96
    call_indirect (type 5)
    drop
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 1))
  ;; Function 8910
  ;; Initial table slot: 8081
  (func $fn_8910 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 36
    i32.add)
  ;; Function 8911
  ;; Public source: void (anonymous namespace)::downsample_3_1<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 138
  (func $fn_8911 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.set 4
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2
        i32.add
        local.tee 5
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 5
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 8
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          v128.load align=2
          local.tee 9
          local.get 9
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 8
          local.get 9
          local.get 9
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 9
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 9
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 6
          v128.load offset=16 align=2
          local.tee 8
          local.get 8
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 9
          local.get 8
          local.get 8
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 8
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 8
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 8
        i32x4.extract_lane 3
        local.set 4
      end
      local.get 2
      i32.const 1
      i32.or
      local.set 5
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=2
        i32.const 1
        i32.shl
        local.get 4
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 4
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 5
        local.set 2
        local.get 1
        i32.const 4
        i32.add
        local.set 1
      end
      local.get 3
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        local.tee 6
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 7
        local.get 1
        i32.load16_u offset=2
        i32.const 1
        i32.shl
        local.get 4
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 5
        local.get 6
        i32.add
        local.get 1
        i32.load16_u offset=8
        local.tee 4
        local.get 7
        local.get 1
        i32.load16_u offset=6
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store16
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8912
  ;; Initial table slot: 3890
  (func $fn_8912 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.store offset=4)
  ;; Function 8913
  ;; Public source: uloc_kw_nextKeyword(UEnumeration*, int*, UErrorCode*) | third_party/externals/icu/source/common/uloc.cpp | match: exact
  ;; Initial table slot: 3889
  (func $fn_8913 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.load offset=4
      local.tee 0
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      local.get 0
      call $fn_218
      local.tee 2
      i32.add
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.store
    end
    local.get 0)
  ;; Function 8914
  ;; Public source: uloc_kw_countKeywords(UEnumeration*, UErrorCode*) | third_party/externals/icu/source/common/uloc.cpp | match: exact
  ;; Initial table slot: 3888
  (func $fn_8914 (type 3) (param i32 i32) (result i32)
    i32.const 0
    local.set 1
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 0
    i32.load8_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 0
        call $fn_218
        local.get 0
        i32.add
        i32.const 1
        i32.add
        local.tee 0
        i32.load8_u
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 8915
  ;; Public source: ucnvsel_close_selector_iterator(UEnumeration*) | third_party/externals/icu/source/common/ucnvsel.cpp | match: exact
  ;; Initial table slot: 3887
  (func $fn_8915 (type 0) (param i32)
    local.get 0
    i32.load offset=4
    i32.load
    call $fn_214
    local.get 0
    i32.load offset=4
    call $fn_214
    local.get 0
    call $fn_214)
  ;; Function 8916
  ;; Public source: void (anonymous namespace)::downsample_3_2<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 137
  (func $fn_8916 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 4
      i32.load16_u
      local.get 1
      i32.load16_u
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 2
        i32.add
        local.tee 2
        i32.add
        local.tee 7
        local.get 3
        i32.const 2
        i32.shl
        local.tee 8
        i32.add
        i32.lt_u
        local.get 7
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.lt_u
        local.get 0
        local.get 2
        local.get 8
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        i32.const 2
        i32.add
        local.set 7
        local.get 2
        local.set 8
        local.get 4
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 6
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 4
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 5
        i32x4.splat
        local.set 10
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          local.tee 5
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 11
          local.get 11
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.get 5
          local.get 8
          i32.add
          local.tee 5
          v128.load align=2
          local.tee 12
          local.get 11
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 10
          local.get 11
          local.get 11
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.get 12
          local.get 11
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 9
          v128.load offset=16 align=2
          local.tee 10
          local.get 10
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.get 5
          v128.load offset=16 align=2
          local.tee 12
          local.get 10
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 10
          local.get 10
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.get 12
          local.get 10
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 10
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 10
          i32x4.add
          i32.const 3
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
        local.get 3
        local.get 6
        i32.eq
        br_if 1 (;@1;)
        local.get 10
        i32x4.extract_lane 3
        local.set 5
      end
      local.get 6
      i32.const 1
      i32.or
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        local.get 4
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        i32.add
        local.tee 2
        local.get 4
        i32.load16_u offset=2
        local.get 1
        i32.load16_u offset=2
        i32.add
        i32.const 1
        i32.shl
        local.get 5
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 7
        local.set 6
      end
      local.get 3
      local.get 7
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 1
        i32.shl
        local.tee 7
        i32.add
        local.get 4
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        i32.add
        local.tee 8
        local.get 4
        i32.load16_u offset=2
        local.get 1
        i32.load16_u offset=2
        i32.add
        i32.const 1
        i32.shl
        local.get 2
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store16
        local.get 5
        local.get 7
        i32.add
        local.get 4
        i32.load16_u offset=8
        local.get 1
        i32.load16_u offset=8
        i32.add
        local.tee 2
        local.get 4
        i32.load16_u offset=6
        local.get 1
        i32.load16_u offset=6
        i32.add
        i32.const 1
        i32.shl
        local.get 8
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store16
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
  ;; Function 8917
  ;; Initial table slot: 4373
  (func $fn_8917 (type 19) (result i32)
    call $fn_777)
  ;; Function 8918
  ;; Public source: void (anonymous namespace)::downsample_3_3<(anonymous namespace)::ColorTypeFilter_16>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 136
  (func $fn_8918 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.get 1
      local.get 2
      i32.add
      local.tee 9
      i32.load16_u
      i32.const 1
      i32.shl
      i32.add
      local.get 2
      local.get 9
      i32.add
      local.tee 10
      i32.load16_u
      i32.add
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 2
        i32.add
        local.tee 17
        local.tee 12
        local.get 3
        i32.const 2
        i32.shl
        local.tee 14
        i32.add
        local.tee 15
        local.get 2
        i32.const 1
        i32.shl
        local.tee 16
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 13
        local.get 12
        local.get 16
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 12
        i32.add
        local.tee 2
        local.get 14
        i32.add
        i32.lt_u
        local.get 2
        local.get 13
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 15
        i32.lt_u
        local.get 12
        local.get 13
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 10
        i32.const 2
        i32.add
        local.set 12
        local.get 9
        i32.const 2
        i32.add
        local.set 13
        local.get 17
        local.set 14
        local.get 10
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 11
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 10
        local.get 2
        local.get 9
        i32.add
        local.set 9
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 8
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.const 1
          i32.shl
          i32.add
          local.get 13
          local.get 8
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.tee 15
          v128.load align=2
          local.tee 5
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 2
          local.get 14
          i32.add
          local.tee 16
          v128.load align=2
          local.tee 6
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 2
          local.get 12
          i32.add
          local.tee 2
          v128.load align=2
          local.tee 7
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 6
          local.get 5
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 7
          local.get 5
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 5
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 5
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 15
          v128.load offset=16 align=2
          local.tee 4
          local.get 4
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 16
          v128.load offset=16 align=2
          local.tee 6
          local.get 4
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 2
          v128.load offset=16 align=2
          local.tee 7
          local.get 4
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 5
          local.get 4
          local.get 4
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 6
          local.get 4
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 7
          local.get 4
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 8
          i32.const 8
          i32.add
          local.tee 8
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 11
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 8
      end
      loop  ;; label = @2
        local.get 0
        local.get 11
        i32.const 1
        i32.shl
        i32.add
        local.get 10
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        local.get 9
        i32.load16_u offset=4
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 2
        local.get 10
        i32.load16_u offset=2
        local.get 1
        i32.load16_u offset=2
        local.get 9
        i32.load16_u offset=2
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 1
        i32.shl
        local.get 8
        i32.add
        i32.add
        i32.const 4
        i32.shr_u
        i32.store16
        local.get 10
        i32.const 4
        i32.add
        local.set 10
        local.get 9
        i32.const 4
        i32.add
        local.set 9
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 8
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8919
  ;; Initial table slot: 3886
  (func $fn_8919 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    call $fn_235)
  ;; Function 8920
  ;; Initial table slot: 3872
  (func $fn_8920 (type 19) (result i32)
    (local i32)
    i32.const 1856912
    i32.const 0
    i32.atomic.store
    i32.const 1856908
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_367
    end
    i32.const 1)
  ;; Function 8921
  ;; Public source: void (anonymous namespace)::downsample_1_2<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 135
  (func $fn_8921 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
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
        local.get 3
        i32.const 12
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
        local.tee 6
        local.get 2
        i32.add
        i32.lt_u
        local.get 4
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 6
        i32.lt_u
        local.get 1
        local.get 2
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 5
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
          local.get 4
          local.get 2
          i32.const 3
          i32.shl
          local.tee 9
          i32.add
          local.tee 7
          v128.load align=4
          local.get 7
          v128.load offset=16 align=4
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          local.get 1
          i16x8.replace_lane 4
          local.get 1
          i16x8.replace_lane 5
          local.get 1
          i16x8.replace_lane 6
          local.get 1
          i16x8.replace_lane 7
          local.tee 10
          local.get 1
          local.get 9
          i32.add
          local.tee 7
          v128.load align=4
          local.get 7
          v128.load offset=16 align=4
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          local.get 1
          i16x8.replace_lane 4
          local.get 1
          i16x8.replace_lane 5
          local.get 1
          i16x8.replace_lane 6
          local.get 1
          i16x8.replace_lane 7
          local.tee 11
          v128.and
          local.get 10
          local.get 11
          v128.xor
          i32.const 1
          i16x8.shr_u
          i16x8.add
          i32x4.extend_low_i16x8_u
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 4
      end
      local.get 5
      i32.const 1
      i32.add
      local.set 2
      local.get 3
      local.get 5
      i32.sub
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.load16_u
        local.get 1
        i32.load16_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 2
        local.set 5
        local.get 1
        i32.const 8
        i32.add
        local.set 1
      end
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 4
        i32.load16_u
        local.get 1
        i32.load16_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store
        local.get 2
        local.get 6
        i32.add
        local.get 4
        i32.load16_u offset=8
        local.get 1
        i32.load16_u offset=8
        i32.add
        i32.const 1
        i32.shr_u
        i32.store
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 5
        i32.const 2
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8922
  ;; Public source: icu::(anonymous namespace)::AliasReplacer::replace(icu::Locale const&, icu::CharString&, UErrorCode&)::$_1::__invoke(void*) | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3870
  (func $fn_8922 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        i32.load
        call $fn_214
      end
      local.get 0
      call $fn_222
    end)
  ;; Function 8923
  ;; Initial table slot: 3868
  (func $fn_8923 (type 19) (result i32)
    (local i32 i32)
    i32.const 1856900
    i32.const 0
    i32.atomic.store
    i32.const 1856896
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        if  ;; label = @3
          local.get 1
          i32.load
          call $fn_214
        end
        local.get 1
        call $fn_222
      end
      local.get 0
      i32.load offset=20
      call $fn_367
      local.get 0
      i32.load offset=16
      call $fn_367
      local.get 0
      i32.load offset=12
      call $fn_367
      local.get 0
      i32.load offset=8
      call $fn_367
      local.get 0
      i32.load offset=4
      call $fn_367
      local.get 0
      call $fn_222
    end
    i32.const 1)
  ;; Function 8924
  ;; Public source: icu::KeywordEnumeration::reset(UErrorCode&) | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3884
  (func $fn_8924 (type 2) (param i32 i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=108
      local.tee 0
      i32.const 126303
      local.get 0
      select
      i32.store offset=116
    end)
  ;; Function 8925
  ;; Public source: icu::KeywordEnumeration::snext(UErrorCode&) | third_party/externals/icu/source/common/locid.cpp | match: likely
  ;; Initial table slot: 3883
  (func $fn_8925 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      i32.const 0
      i32.store offset=12
      block (result i32)  ;; label = @2
        local.get 0
        local.get 3
        i32.const 12
        i32.add
        local.get 1
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 5)
        local.set 4
        local.get 3
        i32.load offset=12
        local.set 2
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            call $fn_218
            local.set 2
          end
          local.get 0
          i32.const 4
          i32.add
          local.tee 5
          local.get 2
          i32.const 1
          i32.add
          call $fn_958
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.store
            i32.const 0
            br 2 (;@2;)
          end
          local.get 4
          local.get 0
          local.get 2
          call $fn_1721
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          local.get 5
          local.get 2
          call $fn_820
        end
        local.get 5
      end
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 8926
  ;; Public source: icu::KeywordEnumeration::next(int*, UErrorCode&) | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3882
  (func $fn_8926 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=116
          local.tee 2
          i32.load8_u
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 2
          call $fn_218
          local.tee 3
          i32.add
          i32.const 1
          i32.add
          i32.store offset=116
          local.get 1
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 0
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.store
    end
    local.get 2)
  ;; Function 8927
  ;; Public source: icu::KeywordEnumeration::count(UErrorCode&) const | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3881
  (func $fn_8927 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=108
      local.tee 0
      i32.const 126303
      local.get 0
      select
      local.tee 1
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        call $fn_218
        local.get 1
        i32.add
        i32.const 1
        i32.add
        local.tee 1
        i32.load8_u
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 8928
  ;; Public source: icu::KeywordEnumeration::clone() const | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3880
  (func $fn_8928 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 120
      call $fn_228
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=116
      local.set 5
      local.get 0
      i32.load offset=108
      local.set 3
      local.get 0
      i32.load offset=112
      local.set 2
      local.get 1
      i32.const 32
      i32.store offset=104
      local.get 1
      i32.const 2
      i32.store16 offset=8
      local.get 1
      local.get 1
      i32.const 68
      i32.add
      i32.store offset=100
      local.get 1
      i32.const 943520
      i32.store offset=4
      local.get 1
      i32.const 1809672
      i32.store
      local.get 1
      local.tee 4
      i32.const 0
      i32.store offset=116
      local.get 1
      local.get 2
      i32.store offset=112
      local.get 1
      i32.const 0
      i32.store offset=108
      local.get 1
      i32.const 1810512
      i32.store
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      call $fn_222
      local.get 1
      local.get 2
      i32.const 1
      i32.add
      call $fn_228
      local.tee 0
      i32.store offset=108
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 126303
      local.get 3
      select
      local.set 3
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 4
      i32.load offset=108
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 4
      i32.load offset=108
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      local.get 5
      local.get 3
      i32.sub
      i32.add
      i32.store offset=116
    end
    local.get 1)
  ;; Function 8929
  ;; Public source: void (anonymous namespace)::downsample_1_3<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 134
  (func $fn_8929 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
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
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 9
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 5
        local.get 0
        local.get 3
        i32.const 2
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
        local.get 9
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.lt_u
        local.get 1
        local.get 7
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 6
        i32.const 3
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
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          local.get 2
          i32.const 3
          i32.shl
          local.tee 10
          i32.add
          local.tee 8
          v128.load align=4
          local.get 8
          v128.load offset=16 align=4
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 1
          local.get 10
          i32.add
          local.tee 8
          v128.load align=4
          local.get 8
          v128.load offset=16 align=4
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          local.get 5
          local.get 10
          i32.add
          local.tee 8
          v128.load align=4
          local.get 8
          v128.load offset=16 align=4
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.store align=4
          local.get 2
          i32.const 4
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
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load16_u
        local.get 1
        i32.load16_u
        local.get 4
        i32.load
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 2
        local.set 6
        local.get 1
        i32.const 8
        i32.add
        local.set 1
      end
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 5
        i32.load16_u
        local.get 1
        i32.load16_u
        local.get 4
        i32.load
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 2
        local.get 7
        i32.add
        local.get 5
        i32.load16_u offset=8
        local.get 1
        i32.load16_u offset=8
        local.get 4
        i32.load offset=8
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 5
        i32.const 16
        i32.add
        local.set 5
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 1
        i32.const 16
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
  ;; Function 8930
  ;; Public source: icu::KeywordEnumeration::getDynamicClassID() const | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3879
  (func $fn_8930 (type 1) (param i32) (result i32)
    i32.const 600156)
  ;; Function 8931
  ;; Public source: icu::KeywordEnumeration::~KeywordEnumeration() | match: exact
  ;; Initial table slot: 3878
  (func $fn_8931 (type 0) (param i32)
    local.get 0
    i32.const 1810512
    i32.store
    local.get 0
    i32.load offset=108
    call $fn_222
    local.get 0
    call $fn_1996
    call $fn_222)
  ;; Function 8932
  ;; Public source: icu::KeywordEnumeration::~KeywordEnumeration() | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3877
  (func $fn_8932 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1810512
    i32.store
    local.get 0
    i32.load offset=108
    call $fn_222
    local.get 0
    call $fn_1996)
  ;; Function 8933
  ;; Public source: void (anonymous namespace)::downsample_2_1<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 133
  (func $fn_8933 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128 v128)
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
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          v128.load align=4
          local.tee 7
          local.get 6
          v128.load offset=16 align=4
          local.tee 8
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          local.get 2
          i16x8.replace_lane 4
          local.get 2
          i16x8.replace_lane 5
          local.get 2
          i16x8.replace_lane 6
          local.get 2
          i16x8.replace_lane 7
          local.tee 9
          local.get 7
          local.get 8
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          local.get 2
          i16x8.replace_lane 4
          local.get 2
          i16x8.replace_lane 5
          local.get 2
          i16x8.replace_lane 6
          local.get 2
          i16x8.replace_lane 7
          local.tee 7
          v128.and
          local.get 9
          local.get 7
          v128.xor
          i32.const 1
          i16x8.shr_u
          i16x8.add
          i32x4.extend_low_i16x8_u
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.or
      local.set 1
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.load16_u offset=4
        local.get 2
        i32.load16_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store
        local.get 1
        local.set 4
        local.get 2
        i32.const 8
        i32.add
        local.set 2
      end
      local.get 1
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 4
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 2
        i32.load16_u offset=4
        local.get 2
        i32.load16_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store
        local.get 1
        local.get 5
        i32.add
        local.get 2
        i32.load16_u offset=12
        local.get 2
        i32.load16_u offset=8
        i32.add
        i32.const 1
        i32.shr_u
        i32.store
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 4
        i32.const 2
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8934
  ;; Initial table slot: 3867
  (func $fn_8934 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    local.get 1
    i32.load
    call $fn_235
    i32.eqz)
  ;; Function 8935
  ;; Public source: void (anonymous namespace)::downsample_2_2<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 132
  (func $fn_8935 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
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
          i32.const 8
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
          local.get 6
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 4
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 5
          i32.const 3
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
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 7
            i32.const 3
            i32.shl
            local.tee 8
            i32.add
            local.tee 9
            v128.load align=4
            local.tee 10
            local.get 9
            v128.load offset=16 align=4
            local.tee 11
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 10
            local.get 11
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i32x4.add
            local.get 6
            local.get 8
            i32.add
            local.tee 8
            v128.load align=4
            local.tee 10
            local.get 8
            v128.load offset=16 align=4
            local.tee 11
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i32x4.add
            local.get 10
            local.get 11
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i32x4.add
            i32.const 2
            i32x4.shr_u
            v128.store align=4
            local.get 7
            i32.const 4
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
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.load16_u offset=4
        local.get 4
        i32.load16_u
        local.get 2
        i32.load16_u offset=4
        local.get 2
        i32.load16_u
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8936
  ;; Public source: icu::Locale::~Locale() | match: exact
  ;; Initial table slot: 3875
  (func $fn_8936 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1809768
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=4
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      call $fn_222
      local.get 1
      i32.load offset=4
      call $fn_222
      local.get 1
      call $fn_222
    end
    local.get 0
    call $fn_222)
  ;; Function 8937
  ;; Public source: icu::Locale::getDynamicClassID() const | third_party/externals/icu/source/common/locid.cpp | match: exact
  ;; Initial table slot: 3876
  (func $fn_8937 (type 1) (param i32) (result i32)
    i32.const 1856856)
  ;; Function 8938
  ;; Public source: void (anonymous namespace)::downsample_2_3<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 131
  (func $fn_8938 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 8
      local.get 2
      i32.add
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 9
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 4
          i32.add
          i32.lt_u
          local.get 5
          local.get 8
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.lt_u
          local.get 1
          local.get 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 4
          local.get 2
          local.get 9
          i32.add
          local.set 5
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 10
            i32.const 3
            i32.shl
            local.tee 11
            i32.add
            local.tee 7
            v128.load align=4
            local.tee 12
            local.get 7
            v128.load offset=16 align=4
            local.tee 13
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i32x4.add
            local.get 8
            local.get 11
            i32.add
            local.tee 7
            v128.load align=4
            local.tee 14
            local.get 7
            v128.load offset=16 align=4
            local.tee 15
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            i32.const 1
            i32x4.shl
            v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
            v128.and
            i32x4.add
            local.get 9
            local.get 11
            i32.add
            local.tee 7
            v128.load align=4
            local.tee 12
            local.get 7
            v128.load offset=16 align=4
            local.tee 13
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i32x4.add
            local.get 14
            local.get 15
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            i32.const 1
            i32x4.shl
            v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
            v128.and
            i32x4.add
            local.get 12
            local.get 13
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i32x4.add
            i32.const 3
            i32x4.shr_u
            v128.store align=4
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 9
        local.set 5
        local.get 8
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load16_u offset=4
        local.get 5
        i32.load16_u
        local.get 2
        i32.load16_u offset=4
        local.get 2
        i32.load16_u
        i32.add
        local.get 4
        i32.load
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        local.get 4
        i32.load offset=4
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8939
  ;; Initial table slot: 3866
  (func $fn_8939 (type 19) (result i32)
    (local i32 i32 i32 i32)
    i32.const 1856860
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 4
      i32.sub
      local.tee 3
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.const 36
        i32.mul
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 36
          i32.sub
          local.tee 1
          i32.const 1809768
          i32.store
          block  ;; label = @4
            local.get 0
            i32.const 32
            i32.sub
            i32.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.const 8
            i32.sub
            i32.load
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            call $fn_222
            local.get 0
            i32.load offset=4
            call $fn_222
            local.get 0
            call $fn_222
          end
          local.get 1
          local.tee 0
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $fn_222
    end
    i32.const 1856860
    i32.const 0
    i32.store
    i32.const 1856920
    i32.const 0
    i32.atomic.store
    i32.const 1856852
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_367
      i32.const 1856852
      i32.const 0
      i32.store
    end
    i32.const 1856848
    i32.const 0
    i32.store
    i32.const 1)
  ;; Function 8940
  ;; Initial table slot: 3862
  (func $fn_8940 (type 19) (result i32)
    (local i32 i32 i32 i32)
    i32.const 1856820
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_367
      i32.const 1856820
      i32.const 0
      i32.store
    end
    i32.const 1856836
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 2
              call $fn_367
            end
            local.get 3
            call $fn_222
            local.get 0
            i32.load
            local.set 2
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=12
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        call $fn_214
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856836
    i32.const 0
    i32.store
    i32.const 1856840
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            call $fn_222
            local.get 0
            i32.load
            local.set 2
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=12
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        call $fn_214
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856840
    i32.const 0
    i32.store
    i32.const 1856844
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            call $fn_222
            local.get 0
            i32.load
            local.set 2
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=12
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        call $fn_214
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856844
    i32.const 0
    i32.store
    i32.const 1856832
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.load
            call $fn_222
            local.get 3
            call $fn_222
            local.get 0
            i32.load
            local.set 2
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=12
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        call $fn_214
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856832
    i32.const 0
    i32.store
    i32.const 1856824
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8941
  ;; Public source: void (anonymous namespace)::downsample_3_1<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 130
  (func $fn_8941 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.set 4
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.add
        local.tee 5
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 5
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
        local.get 4
        i32x4.splat
        local.set 8
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          v128.load align=4
          local.tee 9
          local.get 6
          v128.load offset=16 align=4
          local.tee 10
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 8
          local.get 9
          local.get 10
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.tee 8
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 8
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 8
        i32x4.extract_lane 3
        local.set 4
      end
      local.get 2
      i32.const 1
      i32.or
      local.set 5
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        local.get 4
        i32.add
        local.get 1
        i32.load16_u offset=8
        local.tee 4
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 5
        local.set 2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
      end
      local.get 3
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 1
        i32.load16_u offset=8
        local.tee 7
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        local.get 4
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.get 1
        i32.load16_u offset=16
        local.tee 4
        local.get 7
        local.get 1
        i32.load offset=12
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8942
  ;; Public source: icu::LocaleBuilder::~LocaleBuilder() | match: exact
  ;; Initial table slot: 3861
  (func $fn_8942 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1809736
    i32.store
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      call $fn_222
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_222)
  ;; Function 8943
  ;; Public source: icu::StringEnumeration::operator!=(icu::StringEnumeration const&) const | third_party/externals/icu/source/common/ustrenum.cpp | match: exact
  ;; Initial table slot: 3859
  (func $fn_8943 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 3)
    i32.const 1
    i32.xor)
  ;; Function 8944
  ;; Public source: icu::StringEnumeration::operator==(icu::StringEnumeration const&) const | third_party/externals/icu/source/common/ustrenum.cpp | match: exact
  ;; Initial table slot: 3858
  (func $fn_8944 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    i32.const 4
    i32.sub
    i32.load
    i32.load offset=4
    local.get 1
    i32.load
    i32.const 4
    i32.sub
    i32.load
    i32.load offset=4
    i32.eq)
  ;; Function 8945
  ;; Public source: icu::StringEnumeration::snext(UErrorCode&) | third_party/externals/icu/source/common/ustrenum.cpp | match: exact
  ;; Initial table slot: 3857
  (func $fn_8945 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 4
      i32.const 12
      i32.add
      local.get 1
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 5)
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=12
      local.tee 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 5
        call $fn_218
        local.set 2
      end
      local.get 0
      i32.const 4
      i32.add
      local.tee 3
      local.get 2
      i32.const 1
      i32.add
      call $fn_958
      local.tee 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 7
        i32.store
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 5
      local.get 0
      local.get 2
      call $fn_1721
      local.get 0
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      local.get 3
      local.get 2
      call $fn_820
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 8946
  ;; Public source: icu::StringEnumeration::unext(int*, UErrorCode&) | third_party/externals/icu/source/common/ustrenum.cpp | match: likely
  ;; Initial table slot: 3856
  (func $fn_8946 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.tee 2
      local.get 4
      call $fn_904
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load16_s offset=8
        local.tee 0
        i32.const 5
        i32.shr_s
        local.get 0
        i32.const 0
        i32.lt_s
        select
        i32.store
      end
      local.get 2
      call $fn_3260
      local.set 3
    end
    local.get 3)
  ;; Function 8947
  ;; Public source: icu::StringEnumeration::next(int*, UErrorCode&) | third_party/externals/icu/source/common/ustrenum.cpp | match: close
  ;; Initial table slot: 3855
  (func $fn_8947 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.tee 5
      local.get 4
      call $fn_904
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load16_s offset=8
      local.tee 3
      i32.const 5
      i32.shr_s
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 4
      local.get 0
      i32.load offset=104
      local.tee 3
      i32.ge_s
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.const 2
        i32.div_s
        local.get 3
        i32.add
        local.tee 3
        local.get 3
        local.get 4
        i32.lt_s
        select
        local.set 3
        local.get 0
        i32.load offset=100
        local.tee 4
        local.get 0
        i32.const 68
        i32.add
        local.tee 6
        i32.ne
        if  ;; label = @3
          local.get 4
          call $fn_214
        end
        local.get 0
        local.get 3
        call $fn_228
        local.tee 4
        i32.store offset=100
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 32
          i32.store offset=104
          local.get 0
          local.get 6
          i32.store offset=100
          local.get 2
          i32.const 7
          i32.store
          i32.const 0
          return
        end
        local.get 0
        local.get 3
        i32.store offset=104
        i32.const 0
        local.set 3
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load16_s offset=8
        local.tee 1
        i32.const 5
        i32.shr_s
        local.get 1
        i32.const 0
        i32.lt_s
        select
        i32.store
      end
      local.get 5
      i32.const 2147483647
      local.get 0
      i32.load offset=100
      local.get 0
      i32.load offset=104
      call $fn_3261
      drop
      local.get 0
      i32.load offset=100
      local.set 3
    end
    local.get 3)
  ;; Function 8948
  ;; Public source: void (anonymous namespace)::downsample_3_2<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 129
  (func $fn_8948 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      i32.load16_u
      local.get 1
      i32.load16_u
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 4
        i32.add
        local.tee 10
        local.tee 2
        i32.add
        local.tee 8
        local.get 3
        i32.const 3
        i32.shl
        local.tee 6
        i32.add
        i32.lt_u
        local.get 8
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.lt_u
        local.get 0
        local.get 2
        local.get 6
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.const 4
        i32.add
        local.set 2
        local.get 10
        local.set 8
        local.get 5
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 7
        i32.const 3
        i32.shl
        local.tee 6
        i32.add
        local.set 5
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 11
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          local.get 4
          i32.const 3
          i32.shl
          local.tee 6
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 12
          local.get 9
          v128.load offset=16 align=4
          local.tee 13
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 6
          local.get 8
          i32.add
          local.tee 6
          v128.load align=4
          local.tee 14
          local.get 6
          v128.load offset=16 align=4
          local.tee 15
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 12
          local.get 13
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 14
          local.get 15
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load16_u offset=8
        local.get 1
        i32.load16_u offset=8
        i32.add
        local.tee 2
        local.get 5
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        i32.add
        i32.const 1
        i32.shl
        local.get 4
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8949
  ;; Initial table slot: 3851
  (func $fn_8949 (type 19) (result i32)
    (local i32)
    i32.const 1856804
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_5009
      call $fn_222
    end
    i32.const 1856804
    i32.const 0
    i32.store
    i32.const 1856808
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1856808
    i32.const 0
    i32.store
    i32.const 1856812
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8950
  ;; Public source: void (anonymous namespace)::downsample_3_3<(anonymous namespace)::ColorTypeFilter_1616>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 128
  (func $fn_8950 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      i32.load
      i32.const 1
      i32.shl
      i32.const 131070
      i32.and
      i32.add
      local.get 2
      local.get 5
      i32.add
      local.tee 6
      i32.load16_u
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 12
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 12
        local.tee 8
        local.get 3
        i32.const 3
        i32.shl
        local.tee 11
        i32.add
        local.tee 9
        local.get 2
        i32.const 1
        i32.shl
        local.tee 13
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 10
        local.get 8
        local.get 13
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 11
        i32.add
        i32.lt_u
        local.get 2
        local.get 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.lt_u
        local.get 8
        local.get 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 4
        i32.add
        local.set 8
        local.get 5
        i32.const 4
        i32.add
        local.set 10
        local.get 12
        local.set 11
        local.get 6
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 7
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 6
        local.get 2
        local.get 5
        i32.add
        local.set 5
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 10
          local.get 4
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 15
          local.get 9
          v128.load offset=16 align=4
          local.tee 16
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 2
          local.get 11
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 17
          local.get 9
          v128.load offset=16 align=4
          local.tee 18
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          local.get 2
          local.get 8
          i32.add
          local.tee 2
          v128.load align=4
          local.tee 19
          local.get 2
          v128.load offset=16 align=4
          local.tee 20
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 14
          local.get 15
          local.get 16
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x0001fffe 0x0001fffe 0x0001fffe 0x0001fffe
          v128.and
          local.get 17
          local.get 18
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          local.get 19
          local.get 20
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        i32.load16_u offset=8
        local.get 1
        i32.load16_u offset=8
        local.get 5
        i32.load offset=8
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        local.tee 2
        local.get 6
        i32.load16_u offset=4
        local.get 1
        i32.load16_u offset=4
        local.get 5
        i32.load offset=4
        i32.const 1
        i32.shl
        i32.const 131070
        i32.and
        i32.add
        i32.add
        i32.const 1
        i32.shl
        local.get 4
        i32.add
        i32.add
        i32.const 4
        i32.shr_u
        i32.store
        local.get 6
        i32.const 8
        i32.add
        local.set 6
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8951
  ;; Initial table slot: 3845
  (func $fn_8951 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const -1
      i32.store offset=104
    end)
  ;; Function 8952
  ;; Public source: ures_loc_nextLocale(UEnumeration*, int*, UErrorCode*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  ;; Initial table slot: 3844
  (func $fn_8952 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.get 0
        i32.load offset=104
        local.get 0
        i32.load offset=108
        i32.const 1
        i32.sub
        i32.ge_s
        br_if 1 (;@1;)
        drop
        local.get 0
        local.get 0
        i32.const 112
        i32.add
        local.get 2
        call $fn_1021
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 3
        call $fn_218
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.set 0
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store
    end
    local.get 3)
  ;; Function 8953
  ;; Public source: ures_loc_countLocales(UEnumeration*, UErrorCode*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  ;; Initial table slot: 3842
  (func $fn_8953 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=108)
  ;; Function 8954
  ;; Public source: ures_loc_closeLocales(UEnumeration*) | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  ;; Initial table slot: 3841
  (func $fn_8954 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.const 112
    i32.add
    call $fn_305
    local.get 1
    call $fn_305
    local.get 1
    call $fn_214
    local.get 0
    call $fn_214)
  ;; Function 8955
  ;; Initial table slot: 127
  (func $fn_8955 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32)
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
        local.get 6
        local.get 0
        local.get 3
        i32.const 1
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
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 7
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
          local.get 6
          local.get 2
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          local.tee 11
          v128.load align=2
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 5
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 5
          v128.and
          v128.or
          local.get 1
          local.get 9
          i32.add
          local.tee 9
          v128.load align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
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
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        local.get 1
        i32.load16_u
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.add
        local.tee 2
        i32.const 9
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 2
        i32.const 1
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 1
        i32.const 4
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
  ;; Function 8956
  ;; Initial table slot: 3840
  (func $fn_8956 (type 19) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 1856800
    i32.load
    if  ;; label = @1
      i32.const 1856760
      call $fn_409
      block  ;; label = @2
        i32.const 1856800
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          i32.const -1
          i32.store offset=12
          i32.const 0
          local.set 0
          i32.const 1856800
          i32.load
          local.get 3
          i32.const 12
          i32.add
          call $fn_1482
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.load offset=64
            i32.eqz
            if  ;; label = @5
              i32.const 1856800
              i32.load
              local.set 4
              local.get 1
              i32.load
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=24
                i32.const 1
                i32.sub
                i32.store offset=24
                local.get 1
                i32.load offset=4
                local.set 5
                block  ;; label = @7
                  local.get 4
                  i32.load offset=16
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=8
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 6
                  call_indirect (type 0)
                end
                local.get 4
                i32.load offset=20
                local.tee 0
                i32.const 0
                local.get 5
                select
                if  ;; label = @7
                  local.get 5
                  local.get 0
                  call_indirect (type 0)
                end
                local.get 1
                i32.const 0
                i32.store offset=8
                local.get 1
                i64.const 2147483648
                i64.store align=4
              end
              local.get 2
              i32.const 20
              i32.add
              call $fn_5020
              block  ;; label = @6
                local.get 2
                i32.load
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.const 60
                i32.add
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                call $fn_214
              end
              local.get 2
              i32.load offset=4
              local.tee 0
              if  ;; label = @6
                local.get 0
                call $fn_214
              end
              local.get 2
              i32.load offset=16
              local.tee 0
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load offset=64
                i32.const 1
                i32.sub
                i32.store offset=64
              end
              local.get 2
              i32.load offset=12
              local.tee 1
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.tee 0
                  i32.load offset=12
                  local.tee 1
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 0
                i32.load offset=64
                i32.const 1
                i32.sub
                i32.store offset=64
              end
              local.get 2
              call $fn_214
              i32.const 1
              local.set 0
            end
            i32.const 1856800
            i32.load
            local.get 3
            i32.const 12
            i32.add
            call $fn_1482
            local.tee 1
            br_if 0 (;@4;)
          end
          local.get 0
          br_if 0 (;@3;)
        end
      end
      i32.const 1856784
      i32.atomic.load
      drop
      i32.const 1856800
      i32.load
      call $fn_367
      i32.const 1856800
      i32.const 0
      i32.store
    end
    i32.const 1856792
    i32.const 0
    i32.atomic.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 8957
  ;; Public source: compareEntries(UElement, UElement) | third_party/externals/icu/source/common/uresbund.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3839
  (func $fn_8957 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.tee 4
    i32.load offset=4
    local.set 1
    local.get 0
    i32.load
    local.tee 3
    i32.load offset=4
    local.set 0
    local.get 3
    i32.load
    local.set 3
    local.get 2
    local.get 4
    i32.load
    local.tee 4
    i32.store offset=24
    local.get 2
    local.get 3
    i32.store offset=28
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 8
    i32.add
    call $fn_3243
    if (result i32)  ;; label = @1
      local.get 2
      local.get 1
      i32.store offset=16
      local.get 2
      local.get 0
      i32.store offset=20
      local.get 2
      local.get 0
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store
      local.get 2
      i32.const 4
      i32.add
      local.get 2
      call $fn_3243
      i32.const 0
      i32.ne
    else
      i32.const 0
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8958
  ;; Public source: hashEntry(UElement) | third_party/externals/icu/source/common/uresbund.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3838
  (func $fn_8958 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load
    local.tee 2
    i32.load offset=4
    local.set 0
    local.get 1
    local.get 2
    i32.load
    local.tee 2
    i32.store offset=4
    local.get 1
    local.get 2
    i32.store offset=12
    local.get 1
    i32.const 4
    i32.add
    call $fn_3244
    local.get 1
    local.get 0
    i32.store
    local.get 1
    local.get 0
    i32.store offset=8
    local.get 1
    call $fn_3244
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    i32.const 37
    i32.mul
    i32.add)
  ;; Function 8959
  ;; Initial table slot: 126
  (func $fn_8959 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 6
      local.get 2
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 8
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
        local.tee 9
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 7
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 10
        i32.lt_u
        local.get 0
        local.get 2
        local.get 9
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.lt_u
        local.get 1
        local.get 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 8
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 7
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
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 11
          i32.add
          local.tee 13
          v128.load align=2
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 5
          v128.and
          v128.or
          local.get 6
          local.get 11
          i32.add
          local.tee 14
          v128.load align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 7
          local.get 11
          i32.add
          local.tee 11
          v128.load align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 4
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 13
          v128.load offset=16 align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 14
          v128.load offset=16 align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 4
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 7
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        local.get 6
        i32.load16_u
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 7
        i32.load16_u
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.add
        local.tee 2
        i32.const 10
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8960
  ;; Initial table slot: 125
  (func $fn_8960 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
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
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 4
          local.get 5
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 5
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 5
          v128.and
          v128.or
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          local.tee 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 6
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 9
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 8
          i32.const 8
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
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        v128.load32_zero align=2
        i32x4.extend_low_i16x8_u
        local.tee 4
        i32.const 8
        i32x4.shl
        v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
        v128.and
        local.get 4
        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
        v128.and
        v128.or
        local.tee 4
        i32x4.extract_lane 1
        local.get 4
        i32x4.extract_lane 0
        i32.add
        local.tee 1
        i32.const 9
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 1
        i32.const 1
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 2
        i32.const 4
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
  ;; Function 8961
  ;; Initial table slot: 3837
  (func $fn_8961 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 2
    i32.store16 offset=4
    local.get 0
    i32.const 943520
    i32.store
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 5
          i32.const -268435456
          i32.and
          i32.const 1610612736
          i32.eq
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 5
              i32.const 268435455
              i32.and
              local.tee 1
              local.get 4
              i32.load offset=28
              local.tee 2
              i32.lt_s
              if  ;; label = @6
                local.get 4
                i32.load offset=24
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=8
              local.get 1
              local.get 2
              i32.sub
              i32.const 1
              i32.shl
              i32.add
            end
            local.tee 2
            i32.load16_u
            local.tee 1
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            if  ;; label = @5
              local.get 2
              call $fn_577
              local.set 1
              br 2 (;@3;)
            end
            local.get 1
            i32.const 57326
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 2
              i32.add
              local.set 2
              local.get 1
              i32.const 1023
              i32.and
              local.set 1
              br 2 (;@3;)
            end
            local.get 1
            i32.const 57342
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.load16_u offset=2
              local.get 1
              i32.const 16
              i32.shl
              i32.or
              i32.const 537985024
              i32.add
              local.set 1
              local.get 2
              i32.const 4
              i32.add
              local.set 2
              br 2 (;@3;)
            end
            local.get 2
            i32.load16_u offset=4
            local.get 2
            i32.load16_u offset=2
            i32.const 16
            i32.shl
            i32.or
            local.set 1
            local.get 2
            i32.const 6
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 5
          i32.const 268435455
          i32.gt_u
          br_if 1 (;@2;)
          local.get 5
          if (result i32)  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 5
            i32.const 2
            i32.shl
            i32.add
          else
            i32.const 536400
          end
          local.tee 1
          i32.const 4
          i32.add
          local.set 2
          local.get 1
          i32.load
          local.set 1
        end
        local.get 3
        local.get 2
        i32.store offset=28
        local.get 0
        i32.const 1
        local.get 3
        i32.const 28
        i32.add
        local.get 1
        call $fn_1023
        local.get 3
        local.get 3
        i32.load offset=28
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=40
      call_indirect (type 4)
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load offset=20
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.set 4
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 3
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.load16_u
              local.tee 1
              local.get 4
              i32.load offset=32
              local.tee 5
              i32.ge_s
              if (result i32)  ;; label = @6
                local.get 4
                i32.load offset=28
                local.get 1
                local.get 5
                i32.sub
                i32.add
              else
                local.get 1
              end
              i32.const 1610612736
              i32.or
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=16
            i32.load
          end
          local.tee 1
          i32.const -268435456
          i32.and
          i32.const 1610612736
          i32.eq
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 1
              i32.const 268435455
              i32.and
              local.tee 1
              local.get 4
              i32.load offset=28
              local.tee 2
              i32.lt_s
              if  ;; label = @6
                local.get 4
                i32.load offset=24
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=8
              local.get 1
              local.get 2
              i32.sub
              i32.const 1
              i32.shl
              i32.add
            end
            local.tee 2
            i32.load16_u
            local.tee 1
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            if  ;; label = @5
              local.get 2
              call $fn_577
              local.set 1
              br 2 (;@3;)
            end
            local.get 1
            i32.const 57326
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 2
              i32.add
              local.set 2
              local.get 1
              i32.const 1023
              i32.and
              local.set 1
              br 2 (;@3;)
            end
            local.get 1
            i32.const 57342
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.load16_u offset=2
              local.get 1
              i32.const 16
              i32.shl
              i32.or
              i32.const 537985024
              i32.add
              local.set 1
              local.get 2
              i32.const 4
              i32.add
              local.set 2
              br 2 (;@3;)
            end
            local.get 2
            i32.load16_u offset=4
            local.get 2
            i32.load16_u offset=2
            i32.const 16
            i32.shl
            i32.or
            local.set 1
            local.get 2
            i32.const 6
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.const 268435455
          i32.gt_u
          br_if 1 (;@2;)
          local.get 1
          if (result i32)  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 1
            i32.const 2
            i32.shl
            i32.add
          else
            i32.const 536400
          end
          local.tee 1
          i32.const 4
          i32.add
          local.set 2
          local.get 1
          i32.load
          local.set 1
        end
        local.get 3
        local.get 2
        i32.store offset=8
        local.get 0
        i32.const 1
        local.get 3
        i32.const 8
        i32.add
        local.get 1
        call $fn_1023
        local.get 3
        local.get 3
        i32.load offset=8
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 17
      i32.store
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8962
  ;; Initial table slot: 124
  (func $fn_8962 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 8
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
          local.get 8
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 10
            i32.const 2
            i32.shl
            local.tee 11
            i32.add
            local.tee 12
            v128.load align=2
            local.tee 4
            local.get 6
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            local.tee 6
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            v128.or
            local.get 5
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 8
            local.get 11
            i32.add
            local.tee 11
            v128.load align=2
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 5
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            i32x4.add
            local.tee 4
            i32.const 10
            i32x4.shr_u
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            v128.and
            local.get 4
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            local.get 12
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            v128.or
            local.get 5
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 11
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 5
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            i32x4.add
            local.tee 4
            i32.const 10
            i32x4.shr_u
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            v128.and
            local.get 4
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 10
            i32.const 8
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 8
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        i32.load16_u offset=2
        local.tee 1
        i32.const 255
        i32.and
        local.get 2
        i32.load16_u
        local.tee 8
        i32.const 255
        i32.and
        i32.add
        local.get 8
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.or
        local.get 1
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        local.get 7
        i32.load16_u
        local.tee 1
        i32.const 255
        i32.and
        i32.add
        local.get 1
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        local.get 7
        i32.load16_u offset=2
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.or
        i32.const 16711935
        i32.and
        i32.add
        local.tee 1
        i32.const 10
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 1
        i32.const 2
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8963
  ;; Initial table slot: 3836
  (func $fn_8963 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.const -2
      i32.and
      i32.const 8
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 5
        i32.const 16
        i32.add
        local.tee 6
        local.get 0
        local.get 3
        local.get 0
        i32.load
        i32.load offset=40
        call_indirect (type 4)
        local.get 6
        local.get 1
        local.get 2
        local.get 3
        call $fn_5016
        local.set 6
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 2
              i32.const 0
              i32.ge_s
              br_if 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.store
            br 3 (;@1;)
          end
          local.get 2
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 15
        i32.store
        i32.const 1
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const -268435456
          i32.and
          i32.const 1610612736
          i32.eq
          if  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 4
              i32.const 268435455
              i32.and
              local.tee 2
              local.get 0
              i32.load offset=28
              local.tee 3
              i32.lt_s
              if  ;; label = @6
                local.get 0
                i32.load offset=24
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=8
              local.get 2
              local.get 3
              i32.sub
              i32.const 1
              i32.shl
              i32.add
            end
            local.tee 0
            i32.load16_u
            local.tee 2
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            if  ;; label = @5
              local.get 0
              call $fn_577
              local.set 3
              br 2 (;@3;)
            end
            local.get 2
            i32.const 57326
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 2
              i32.add
              local.set 0
              local.get 2
              i32.const 1023
              i32.and
              local.set 3
              br 2 (;@3;)
            end
            local.get 2
            i32.const 57342
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load16_u offset=2
              local.get 2
              i32.const 16
              i32.shl
              i32.or
              i32.const 537985024
              i32.add
              local.set 3
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              br 2 (;@3;)
            end
            local.get 0
            i32.load16_u offset=4
            local.get 0
            i32.load16_u offset=2
            i32.const 16
            i32.shl
            i32.or
            local.set 3
            local.get 0
            i32.const 6
            i32.add
            local.set 0
            br 1 (;@3;)
          end
          local.get 4
          i32.const 268435455
          i32.gt_u
          br_if 1 (;@2;)
          local.get 4
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=4
            local.get 4
            i32.const 2
            i32.shl
            i32.add
          else
            i32.const 536400
          end
          local.tee 3
          i32.const 4
          i32.add
          local.set 0
          local.get 3
          i32.load
          local.set 3
        end
        local.get 5
        local.get 0
        i32.store offset=12
        i32.const 1
        local.set 6
        local.get 1
        i32.const 1
        local.get 5
        i32.const 12
        i32.add
        local.get 3
        call $fn_1023
        local.get 5
        local.get 5
        i32.load offset=12
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 3
      i32.const 17
      i32.store
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 8964
  ;; Public source: icu::ResourceDataValue::getStringArray(icu::UnicodeString*, int, UErrorCode&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  ;; Initial table slot: 3835
  (func $fn_8964 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=4
    local.get 4
    local.get 0
    local.get 3
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 4)
    local.get 4
    local.get 1
    local.get 2
    local.get 3
    call $fn_5016
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8965
  ;; Initial table slot: 3834
  (func $fn_8965 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.const 268435455
      i32.and
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 0
      local.get 1
      i32.const 268435455
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        i32.load
        i32.const 3
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=4
        i32.const 8709
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=6
        i32.const 8709
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=8
        i32.const 8709
        i32.eq
        return
      end
      local.get 1
      i32.const -268435456
      i32.and
      i32.const 1610612736
      i32.ne
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=28
        local.tee 1
        local.get 2
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.get 2
        local.get 1
        i32.sub
        i32.const 1
        i32.shl
        i32.add
      end
      local.tee 0
      i32.load16_u
      local.tee 1
      i32.const 56323
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 8709
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=2
        i32.const 8709
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=4
        i32.const 8709
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=6
        i32.eqz
        return
      end
      local.get 0
      i32.load16_u offset=2
      i32.const 8709
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=4
      i32.const 8709
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=6
      i32.const 8709
      i32.eq
      local.set 3
    end
    local.get 3)
  ;; Function 8966
  ;; Public source: icu::ResourceDataValue::getUInt(UErrorCode&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  ;; Initial table slot: 3829
  (func $fn_8966 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.const -268435456
      i32.and
      i32.const 1879048192
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 17
        i32.store
      end
      local.get 0
      i32.const 268435455
      i32.and
    else
      i32.const 0
    end)
  ;; Function 8967
  ;; Public source: icu::ResourceDataValue::getInt(UErrorCode&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  ;; Initial table slot: 3828
  (func $fn_8967 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.const -268435456
      i32.and
      i32.const 1879048192
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 17
        i32.store
      end
      local.get 0
      i32.const 4
      i32.shl
      i32.const 4
      i32.shr_s
    else
      i32.const 0
    end)
  ;; Function 8968
  ;; Initial table slot: 123
  (func $fn_8968 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 10
      local.get 2
      i32.add
      local.set 11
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
          local.tee 7
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 11
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 7
          i32.add
          i32.lt_u
          local.get 8
          local.get 10
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.lt_u
          local.get 1
          local.get 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 10
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 2
          local.get 11
          i32.add
          local.set 8
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 12
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 12
            i32.const 2
            i32.shl
            local.tee 13
            i32.add
            local.tee 14
            v128.load align=2
            local.tee 5
            local.get 6
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            local.tee 6
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 11
            local.get 13
            i32.add
            local.tee 15
            v128.load align=2
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 10
            local.get 13
            i32.add
            local.tee 13
            v128.load align=2
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            local.tee 4
            i32.const 11
            i32x4.shr_u
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            v128.and
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            local.get 14
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 15
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            local.get 13
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            local.get 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            i32.const 8
            i32x4.shl
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            v128.and
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            local.tee 4
            i32.const 11
            i32x4.shr_u
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            v128.and
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            v128.or
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 12
            i32.const 8
            i32.add
            local.tee 12
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 11
        local.set 8
        local.get 10
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        i32.load16_u
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.or
        i32.const 16711935
        i32.and
        local.get 2
        i32.load16_u offset=2
        local.tee 1
        i32.const 255
        i32.and
        i32.add
        local.get 1
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        local.get 8
        i32.load16_u
        local.tee 1
        i32.const 255
        i32.and
        i32.add
        local.get 1
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        local.get 8
        i32.load16_u offset=2
        local.tee 1
        i32.const 255
        i32.and
        i32.add
        local.get 1
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        local.get 7
        i32.load16_u
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.or
        i32.const 16711935
        i32.and
        local.get 7
        i32.load16_u offset=2
        local.tee 1
        i32.const 255
        i32.and
        i32.add
        local.get 1
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.tee 1
        i32.const 11
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 8
        i32.const 4
        i32.add
        local.set 8
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8969
  ;; Public source: icu::ResourceDataValue::getAliasString(int&, UErrorCode&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  ;; Initial table slot: 3827
  (func $fn_8969 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.const -268435456
      i32.and
      i32.const 805306368
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 0
        local.get 1
        local.get 3
        i32.const 268435455
        i32.and
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
        else
          i32.const 536400
        end
        local.tee 2
        i32.load
        i32.store
        local.get 2
        i32.const 4
        i32.add
        return
      end
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 17
      i32.store
    end
    i32.const 0)
  ;; Function 8970
  ;; Initial table slot: 3825
  (func $fn_8970 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12
    i32.const 28
    i32.shr_u
    i32.const 536384
    i32.add
    i32.load8_s)
  ;; Function 8971
  ;; Public source: isAcceptable(void*, char const*, char const*, UDataInfo const*) | match: exact
  ;; Initial table slot: 3821
  (func $fn_8971 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 3
    i32.load offset=12 align=2
    i32.store align=1
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 3
      i32.load16_u
      i32.const 20
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=4
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=5
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=6
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=8
      i32.const 82
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=9
      i32.const 101
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=10
      i32.const 115
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=11
      i32.const 66
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.sub
      i32.const 255
      i32.and
      i32.const 3
      i32.lt_u
      local.set 0
    end
    local.get 0)
  ;; Function 8972
  ;; Public source: DataCacheElement_deleter(void*) | third_party/externals/icu/source/common/udata.cpp | match: exact
  ;; Initial table slot: 3820
  (func $fn_8972 (type 0) (param i32)
    local.get 0
    i32.load offset=4
    call $fn_507
    local.get 0
    i32.load
    call $fn_214
    local.get 0
    call $fn_214)
  ;; Function 8973
  ;; Initial table slot: 122
  (func $fn_8973 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.or
      i32.const 16711935
      i32.and
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2
        i32.add
        local.tee 9
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 9
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 8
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
          local.get 9
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 10
          v128.load align=2
          local.tee 5
          local.get 6
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 6
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 6
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 6
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          local.tee 5
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 5
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 10
          v128.load offset=16 align=2
          local.tee 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 7
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 7
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 4
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          local.tee 5
          i32.const 10
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 5
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 2
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 9
        i32.const 8
        i32.shl
        local.get 9
        i32.or
        i32.const 16711935
        i32.and
        local.tee 9
        local.get 2
        local.get 1
        i32.load16_u offset=2
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 2
        i32.const 10
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 9
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8974
  ;; Initial table slot: 3817
  (func $fn_8974 (type 19) (result i32)
    (local i32)
    i32.const 1856744
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_367
      i32.const 1856744
      i32.const 0
      i32.store
    end
    i32.const 1856748
    i32.const 0
    i32.atomic.store
    block  ;; label = @1
      i32.const 1856704
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856704
      i32.const 0
      i32.store
      i32.const 1856708
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856708
      i32.const 0
      i32.store
      i32.const 1856712
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856712
      i32.const 0
      i32.store
      i32.const 1856716
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856716
      i32.const 0
      i32.store
      i32.const 1856720
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856720
      i32.const 0
      i32.store
      i32.const 1856724
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856724
      i32.const 0
      i32.store
      i32.const 1856728
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856728
      i32.const 0
      i32.store
      i32.const 1856732
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856732
      i32.const 0
      i32.store
      i32.const 1856736
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856736
      i32.const 0
      i32.store
      i32.const 1856740
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_507
      i32.const 1856740
      i32.const 0
      i32.store
    end
    i32.const 1856756
    i32.const 0
    i32.atomic.store
    i32.const 1)
  ;; Function 8975
  ;; Initial table slot: 121
  (func $fn_8975 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 4
      i32.const 8
      i32.shl
      local.get 4
      i32.or
      i32.const 16711935
      i32.and
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      i32.load16_u
      local.tee 4
      i32.const 255
      i32.and
      i32.add
      local.get 4
      i32.const 8
      i32.shl
      i32.const 16711680
      i32.and
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 2
        i32.add
        local.tee 10
        local.tee 2
        i32.add
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        i32.lt_u
        local.get 8
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.lt_u
        local.get 0
        local.get 2
        local.get 6
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.const 2
        i32.add
        local.set 2
        local.get 10
        local.set 8
        local.get 5
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.set 5
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 11
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 8
          local.get 4
          i32.const 2
          i32.shl
          local.tee 6
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 12
          local.get 14
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 14
          v128.and
          v128.or
          local.get 2
          local.get 6
          i32.add
          local.tee 6
          v128.load align=2
          local.tee 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 15
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 11
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 12
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 11
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          local.tee 12
          i32.const 11
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          local.tee 12
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 13
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 6
          v128.load offset=16 align=2
          local.tee 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 15
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 11
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 12
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 11
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          local.tee 12
          i32.const 11
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load16_u offset=4
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.add
        local.tee 2
        local.get 4
        local.get 1
        i32.load16_u offset=2
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.or
        i32.const 16711935
        i32.and
        local.get 5
        i32.load16_u offset=2
        local.tee 4
        i32.const 255
        i32.and
        i32.add
        local.get 4
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 4
        i32.const 11
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 4
        i32.const 3
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8976
  ;; Public source: pointerTOCLookupFn(UDataMemory const*, char const*, int*, UErrorCode*) | third_party/externals/icu/source/common/ucmndata.cpp | match: close
  ;; Initial table slot: 3815
  (func $fn_8976 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.load
          local.tee 8
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 7
          i32.const 8
          i32.add
          local.tee 13
          i32.load
          local.set 0
          i32.const 0
          local.set 3
          local.get 1
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.set 10
              local.get 0
              i32.load8_u
              local.set 5
              local.get 4
              i32.load8_u
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              local.get 6
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 5
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          local.get 7
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.set 0
          i32.const 0
          local.set 3
          local.get 1
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.set 7
              local.get 0
              i32.load8_u
              local.set 5
              local.get 4
              i32.load8_u
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const 1
              i32.add
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              local.get 6
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 8
          i32.const 1
          i32.sub
          local.set 9
          local.get 5
          local.get 6
          i32.ne
          if  ;; label = @4
            local.get 8
            i32.const 3
            i32.lt_s
            br_if 2 (;@2;)
            i32.const 1
            local.set 11
            loop  ;; label = @5
              local.get 10
              local.get 7
              local.get 7
              local.get 10
              i32.gt_s
              select
              local.tee 3
              local.get 13
              local.get 9
              local.get 11
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 5
              i32.const 3
              i32.shl
              i32.add
              i32.load
              i32.add
              local.set 0
              local.get 1
              local.get 3
              i32.add
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.set 6
                  local.get 0
                  i32.load8_u
                  local.set 12
                  local.get 4
                  i32.load8_u
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 8
                  local.get 12
                  i32.eq
                  br_if 1 (;@6;)
                end
              end
              block  ;; label = @6
                local.get 8
                local.get 12
                i32.lt_u
                if  ;; label = @7
                  local.get 6
                  local.set 7
                  local.get 5
                  local.set 9
                  br 1 (;@6;)
                end
                local.get 8
                local.get 12
                i32.eq
                if  ;; label = @7
                  local.get 5
                  local.set 9
                  br 6 (;@1;)
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 11
                local.get 6
                local.set 10
              end
              local.get 9
              local.get 11
              i32.gt_s
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 8
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=4
        local.set 14
      end
      local.get 14
      return
    end
    local.get 2
    i32.const -1
    i32.store
    local.get 13
    local.get 9
    i32.const 3
    i32.shl
    i32.add
    i32.load offset=4
    local.tee 0
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=2
        i32.const 218
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=3
          i32.const 39
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 8
        i32.add
        local.set 0
      end
      local.get 0
    else
      i32.const 0
    end)
  ;; Function 8977
  ;; Public source: offsetTOCLookupFn(UDataMemory const*, char const*, int*, UErrorCode*) | third_party/externals/icu/source/common/ucmndata.cpp | match: exact
  ;; Initial table slot: 3813
  (func $fn_8977 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.load
          local.tee 10
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 6
          i32.const 4
          i32.add
          local.set 11
          local.get 6
          local.get 6
          i32.load offset=4
          i32.add
          local.set 0
          i32.const 0
          local.set 3
          local.get 1
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.set 12
              local.get 0
              i32.load8_u
              local.set 5
              local.get 4
              i32.load8_u
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              local.get 8
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 5
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          local.get 6
          local.get 11
          local.get 10
          i32.const 1
          i32.sub
          local.tee 7
          i32.const 3
          i32.shl
          i32.add
          i32.load
          i32.add
          local.set 0
          i32.const 0
          local.set 3
          local.get 1
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.set 8
              local.get 0
              i32.load8_u
              local.set 5
              local.get 4
              i32.load8_u
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              local.get 9
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 5
          local.get 9
          i32.ne
          if  ;; label = @4
            local.get 10
            i32.const 3
            i32.lt_s
            br_if 2 (;@2;)
            i32.const 1
            local.set 13
            loop  ;; label = @5
              local.get 12
              local.get 8
              local.get 8
              local.get 12
              i32.gt_s
              select
              local.tee 3
              local.get 6
              local.get 11
              local.get 7
              local.get 13
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 9
              i32.const 3
              i32.shl
              i32.add
              i32.load
              i32.add
              i32.add
              local.set 0
              local.get 1
              local.get 3
              i32.add
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.set 5
                  local.get 0
                  i32.load8_u
                  local.set 14
                  local.get 4
                  i32.load8_u
                  local.tee 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 14
                  local.get 15
                  i32.eq
                  br_if 1 (;@6;)
                end
              end
              block  ;; label = @6
                local.get 14
                local.get 15
                i32.gt_u
                if  ;; label = @7
                  local.get 5
                  local.set 8
                  local.get 9
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 14
                local.get 15
                i32.eq
                if  ;; label = @7
                  local.get 9
                  local.set 7
                  br 6 (;@1;)
                end
                local.get 9
                i32.const 1
                i32.add
                local.set 13
                local.get 5
                local.set 12
              end
              local.get 7
              local.get 13
              i32.gt_s
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 10
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=4
        local.set 16
      end
      local.get 16
      return
    end
    local.get 11
    local.get 7
    i32.const 3
    i32.shl
    i32.add
    local.set 0
    i32.const -1
    local.set 4
    local.get 2
    local.get 10
    local.get 7
    i32.const 1
    i32.add
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=4
      i32.sub
    else
      i32.const -1
    end
    i32.store
    local.get 6
    local.get 0
    i32.load offset=4
    i32.add)
  ;; Function 8978
  ;; Initial table slot: 120
  (func $fn_8978 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 4
      i32.const 8
      i32.shl
      local.get 4
      i32.or
      i32.const 16711935
      i32.and
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      local.get 2
      i32.add
      local.tee 6
      i32.load16_u
      local.tee 4
      i32.const 255
      i32.and
      i32.add
      local.get 4
      i32.const 8
      i32.shl
      i32.const 16711680
      i32.and
      i32.add
      local.get 5
      i32.load16_u
      local.tee 4
      i32.const 8
      i32.shl
      local.get 4
      i32.or
      i32.const 16711935
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 2
        i32.add
        local.tee 13
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 10
        i32.add
        local.tee 11
        local.get 2
        i32.const 1
        i32.shl
        local.tee 12
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        local.get 8
        local.get 12
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 10
        i32.add
        i32.lt_u
        local.get 2
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 11
        i32.lt_u
        local.get 8
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 2
        i32.add
        local.set 8
        local.get 5
        i32.const 2
        i32.add
        local.set 9
        local.get 13
        local.set 10
        local.get 6
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 6
        local.get 2
        local.get 5
        i32.add
        local.set 5
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 9
          local.get 4
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.tee 11
          v128.load align=2
          local.tee 15
          local.get 18
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 18
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 18
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 18
          v128.and
          v128.or
          i32.const 2
          i32x4.shl
          local.get 2
          local.get 10
          i32.add
          local.tee 12
          v128.load align=2
          local.tee 17
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 16
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 16
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 2
          local.get 8
          i32.add
          local.tee 2
          v128.load align=2
          local.tee 16
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 19
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 14
          local.get 17
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 15
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 16
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          local.tee 15
          i32.const 12
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 15
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=2
          local.tee 15
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 17
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 17
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 2
          i32x4.shl
          local.get 12
          v128.load offset=16 align=2
          local.tee 17
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 16
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 16
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 2
          v128.load offset=16 align=2
          local.tee 16
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 19
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 14
          local.get 17
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          local.get 15
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 16
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          local.tee 15
          i32.const 12
          i32x4.shr_u
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 15
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        local.get 5
        i32.load16_u offset=4
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u offset=4
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.or
        i32.const 16711935
        i32.and
        i32.add
        local.tee 2
        local.get 4
        local.get 5
        i32.load16_u offset=2
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.or
        i32.const 16711935
        i32.and
        i32.const 2
        i32.shl
        local.get 1
        i32.load16_u offset=2
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.or
        i32.const 16711935
        i32.and
        local.get 6
        i32.load16_u offset=2
        local.tee 4
        i32.const 255
        i32.and
        i32.add
        local.get 4
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.add
        local.tee 4
        i32.const 12
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 4
        i32.const 4
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8979
  ;; Public source: icu::sortComparator(void const*, void const*, void const*) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  ;; Initial table slot: 3809
  (func $fn_8979 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    local.set 4
    local.get 1
    i32.load
    local.set 0
    local.get 3
    local.get 2
    i32.load
    local.tee 1
    i32.store offset=8
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    local.get 0
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.get 3
    local.get 4
    call_indirect (type 3)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8980
  ;; Initial table slot: 119
  (func $fn_8980 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 11
      block  ;; label = @2
        local.get 3
        i32.const 2
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 11
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 11
        i32.const 16
        i32.add
        local.set 14
        local.get 1
        i32.const 16
        i32.add
        local.set 15
        local.get 11
        local.get 3
        i32.const -2
        i32.or
        local.get 3
        i32.add
        local.tee 12
        i32.const 4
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
          i32.const 3
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 2
          i32.const 4
          i32.shl
          local.tee 10
          i32.add
          i64.load
          local.tee 18
          i64x2.splat
          local.get 10
          local.get 15
          i32.add
          i64.load
          local.tee 17
          i64x2.replace_lane 1
          local.tee 5
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 10
          local.get 11
          i32.add
          i64.load
          local.tee 19
          i64x2.splat
          local.get 10
          local.get 14
          i32.add
          i64.load
          local.tee 20
          i64x2.replace_lane 1
          local.tee 7
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 7
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 4
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 8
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
          local.tee 8
          i32.const 13
          i32x4.shr_u
          local.get 6
          local.get 8
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 4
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
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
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
          local.get 7
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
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
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 18
          i32.wrap_i64
          local.tee 10
          i16x8.splat
          local.get 17
          i32.wrap_i64
          local.tee 13
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 10
          i32x4.splat
          local.get 13
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 10
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 13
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
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 19
          i32.wrap_i64
          local.tee 10
          i16x8.splat
          local.get 20
          i32.wrap_i64
          local.tee 13
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 10
          i32x4.splat
          local.get 13
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 10
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 13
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
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 4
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
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 7
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 5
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
          local.tee 5
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 5
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 11
      end
      loop  ;; label = @2
        local.get 0
        local.get 12
        i32.const 3
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load
        local.tee 18
        i64.const 32
        i64.shr_u
        local.tee 17
        i64x2.splat
        local.get 18
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 17
        i32.wrap_i64
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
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
        local.get 11
        i64.load
        local.tee 17
        i64.const 32
        i64.shr_u
        local.tee 19
        i64x2.splat
        local.get 17
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 19
        i32.wrap_i64
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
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
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 4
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
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 18
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 18
        i32.wrap_i64
        local.tee 9
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 9
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 9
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 17
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 17
        i32.wrap_i64
        local.tee 9
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 9
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 9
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
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 4
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 11
        i32.const 16
        i32.add
        local.set 11
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8981
  ;; Public source: icu::UVector::~UVector() | match: exact
  ;; Initial table slot: 3811
  (func $fn_8981 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 944520
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 2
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
          local.set 1
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 1
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.load offset=12
    call $fn_214
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    call $fn_222)
  ;; Function 8982
  ;; Public source: icu::UVector::getDynamicClassID() const | third_party/externals/icu/source/common/uvector.cpp | match: exact
  ;; Initial table slot: 3812
  (func $fn_8982 (type 1) (param i32) (result i32)
    i32.const 1856697)
  ;; Function 8983
  ;; Public source: uhash_compareIStringView | third_party/externals/icu/source/common/uhash.cpp | match: exact
  ;; Initial table slot: 3863
  (func $fn_8983 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    local.tee 3
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 3
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load
        local.get 1
        i32.add
        i32.load8_s
        local.tee 2
        i32.const 32
        i32.or
        local.get 2
        local.get 2
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.lt_u
        select
        local.get 3
        i32.load
        local.get 1
        i32.add
        i32.load8_s
        local.tee 2
        i32.const 32
        i32.or
        local.get 2
        local.get 2
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.lt_u
        select
        i32.eq
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 8984
  ;; Initial table slot: 118
  (func $fn_8984 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 12
      local.get 2
      i32.add
      local.set 13
      block  ;; label = @2
        local.get 3
        i32.const 2
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.tee 10
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 13
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 15
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 12
        local.get 15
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
        local.get 15
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 12
        i32.const 16
        i32.add
        local.set 18
        local.get 13
        i32.const 16
        i32.add
        local.set 19
        local.get 1
        i32.const 16
        i32.add
        local.set 20
        local.get 12
        local.get 3
        i32.const -2
        i32.or
        local.get 3
        i32.add
        local.tee 16
        i32.const 4
        i32.shl
        local.tee 15
        i32.add
        local.get 13
        local.get 15
        i32.add
        local.get 1
        local.get 15
        i32.add
        loop  ;; label = @3
          local.get 0
          local.get 17
          i32.const 3
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 17
          i32.const 4
          i32.shl
          local.tee 11
          i32.add
          i64.load
          local.tee 21
          i64x2.splat
          local.get 11
          local.get 20
          i32.add
          i64.load
          local.tee 22
          i64x2.replace_lane 1
          local.tee 5
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          local.get 12
          i32.add
          i64.load
          local.tee 23
          i64x2.splat
          local.get 11
          local.get 18
          i32.add
          i64.load
          local.tee 24
          i64x2.replace_lane 1
          local.tee 7
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          local.get 13
          i32.add
          i64.load
          local.tee 25
          i64x2.splat
          local.get 11
          local.get 19
          i32.add
          i64.load
          local.tee 26
          i64x2.replace_lane 1
          local.tee 8
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 9
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 7
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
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
          local.get 8
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 6
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 6
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 6
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 4
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 9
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
          local.tee 9
          i32.const 13
          i32x4.shr_u
          local.get 6
          local.get 9
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 4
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
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 5
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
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
          local.get 7
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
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
          local.get 8
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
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
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 21
          i32.wrap_i64
          local.tee 11
          i16x8.splat
          local.get 22
          i32.wrap_i64
          local.tee 14
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 11
          i32x4.splat
          local.get 14
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 11
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 14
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
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 23
          i32.wrap_i64
          local.tee 11
          i16x8.splat
          local.get 24
          i32.wrap_i64
          local.tee 14
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 11
          i32x4.splat
          local.get 14
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 11
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 14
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
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 25
          i32.wrap_i64
          local.tee 11
          i16x8.splat
          local.get 26
          i32.wrap_i64
          local.tee 14
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 11
          i32x4.splat
          local.get 14
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 11
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 14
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
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 4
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
          local.tee 7
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 7
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 5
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
          local.tee 5
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 5
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 17
          i32.const 2
          i32.add
          local.tee 17
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 13
        local.set 12
      end
      loop  ;; label = @2
        local.get 0
        local.get 16
        i32.const 3
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load
        local.tee 21
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 21
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 10
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 10
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 10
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 12
        i64.load
        local.tee 22
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 22
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 10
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
        local.get 10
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
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 13
        i64.load
        local.tee 23
        i64.const 32
        i64.shr_u
        local.tee 24
        i64x2.splat
        local.get 23
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 24
        i32.wrap_i64
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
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
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 4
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
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 21
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 21
        i32.wrap_i64
        local.tee 10
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 10
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 10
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 22
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 22
        i32.wrap_i64
        local.tee 10
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 10
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 10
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
        local.get 4
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 23
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 23
        i32.wrap_i64
        local.tee 10
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 10
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 10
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
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 4
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 5
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 5
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 13
        i32.const 16
        i32.add
        local.set 13
        local.get 12
        i32.const 16
        i32.add
        local.set 12
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 16
        i32.const 1
        i32.add
        local.tee 16
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8985
  ;; Public source: uhash_compareUChars | third_party/externals/icu/source/common/uhash.cpp | match: exact
  ;; Initial table slot: 3847
  (func $fn_8985 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    local.tee 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load16_u
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i32.load16_u
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 2
            local.set 3
            br 2 (;@2;)
          end
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 0
          i32.load16_u offset=2
          local.set 2
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 2
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load16_u
      local.get 3
      i32.const 65535
      i32.and
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 8986
  ;; Initial table slot: 3864
  (func $fn_8986 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.set 1
      i32.const 0
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.const 32
        i32.sub
        i32.const 32
        i32.div_s
        local.set 3
        local.get 0
        local.get 1
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 2
          i32.const 37
          i32.mul
          local.get 0
          i32.load8_s
          local.tee 1
          i32.const 32
          i32.or
          local.get 1
          local.get 1
          i32.const 65
          i32.sub
          i32.const 255
          i32.and
          i32.const 26
          i32.lt_u
          select
          i32.const 255
          i32.and
          i32.add
          local.set 2
          local.get 0
          local.get 3
          i32.add
          i32.const 1
          i32.add
          local.tee 0
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
    end)
  ;; Function 8987
  ;; Public source: uhash_hashUChars | third_party/externals/icu/source/common/uhash.cpp | match: exact
  ;; Initial table slot: 3848
  (func $fn_8987 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 0
    call $fn_577
    call $fn_2455)
  ;; Function 8988
  ;; Initial table slot: 117
  (func $fn_8988 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 4
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 3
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
        i32.const 2147483646
        i32.and
        local.tee 13
        i32.const 4
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 11
          i32.const 3
          i32.shl
          i32.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 1
          local.get 11
          i32.const 4
          i32.shl
          i32.add
          local.tee 12
          v128.load align=8
          local.tee 4
          local.get 12
          v128.load offset=16 align=8
          local.tee 6
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 8
          i32.const 32
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          local.get 6
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 9
          i32.const 32
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 10
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i32.const 48
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 9
          i32.const 48
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 7
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 10
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 7
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 10
          i32.const 13
          i32x4.shr_u
          local.get 7
          local.get 10
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 5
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
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i32.const 16
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 9
          i32.const 16
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 8
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 4
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 12
          i16x8.splat
          local.get 6
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 14
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 12
          i32x4.splat
          local.get 14
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 12
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 14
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
          local.get 4
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 12
          i16x8.splat
          local.get 6
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 14
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 12
          i32x4.splat
          local.get 14
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 12
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 14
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
          f32x4.add
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.mul
          local.tee 4
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 4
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
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 8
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
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 11
          i32.const 2
          i32.add
          local.tee 11
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 13
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 13
        i32.const 3
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i64.load
        local.tee 16
        i64.const 32
        i64.shr_u
        local.tee 15
        i64x2.splat
        local.get 16
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 15
        i32.wrap_i64
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i32.const 8
        i32.add
        i64.load
        local.tee 15
        i64.const 32
        i64.shr_u
        local.tee 17
        i64x2.splat
        local.get 15
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 17
        i32.wrap_i64
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 4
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
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 16
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 16
        i32.wrap_i64
        local.tee 11
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 11
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 11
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i32.load offset=8
        local.tee 1
        i16x8.splat
        local.get 15
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.tee 11
        i16x8.replace_lane 0
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 11
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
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
        f32x4.add
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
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
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8989
  ;; Initial table slot: 116
  (func $fn_8989 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 15
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 4
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 15
          local.get 0
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 18
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 18
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 15
          local.get 3
          i32.const 2147483646
          i32.and
          local.tee 19
          i32.const 4
          i32.shl
          local.tee 18
          i32.add
          local.set 2
          local.get 1
          local.get 18
          i32.add
          local.set 18
          loop  ;; label = @4
            local.get 0
            local.get 20
            i32.const 3
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 20
            i32.const 4
            i32.shl
            local.tee 16
            i32.add
            local.tee 17
            v128.load align=8
            local.tee 4
            local.get 17
            v128.load offset=16 align=8
            local.tee 6
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 8
            i32.const 32
            i64x2.shr_u
            local.tee 9
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 10
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 9
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 9
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 9
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            local.get 16
            i32.add
            local.tee 16
            v128.load align=8
            local.tee 9
            local.get 16
            v128.load offset=16 align=8
            local.tee 10
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 14
            i32.const 32
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 11
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 4
            local.get 6
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 11
            i32.const 32
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 12
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            local.get 10
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 12
            i32.const 32
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 13
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            i32.const 48
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 14
            i32.const 48
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            i32.const 48
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 12
            i32.const 48
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 5
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 13
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 7
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 13
            i32.const 13
            i32x4.shr_u
            local.get 7
            local.get 13
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.or
            local.get 5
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
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
            i32x4.add
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
            i32.const 32
            i64x2.shl
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            i32.const 16
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 14
            i32.const 16
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 11
            i32.const 16
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 12
            i32.const 16
            i64x2.shr_u
            local.tee 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 5
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 5
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 5
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 8
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 4
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 16
            i16x8.splat
            local.get 6
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 17
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 16
            i32x4.splat
            local.get 17
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 16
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
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 16
            i16x8.splat
            local.get 10
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 17
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 16
            i32x4.splat
            local.get 17
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 16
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
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 4
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 16
            i16x8.splat
            local.get 6
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 17
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 16
            i32x4.splat
            local.get 17
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 16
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
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 16
            i16x8.splat
            local.get 10
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 17
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 16
            i32x4.splat
            local.get 17
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 16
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
            f32x4.add
            v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
            f32x4.mul
            local.tee 4
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            local.get 4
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
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.or
            local.get 8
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
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
            i32x4.add
            v128.or
            i64x2.extend_low_i32x4_u
            v128.or
            v128.store align=8
            local.get 20
            i32.const 2
            i32.add
            local.tee 20
            local.get 19
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 19
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 18
        local.get 15
        local.set 2
      end
      loop  ;; label = @2
        local.get 0
        local.get 19
        i32.const 3
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 18
        i64.load
        local.tee 21
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 21
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 15
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i64.load
        local.tee 22
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 22
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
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
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 18
        i32.const 8
        i32.add
        i64.load
        local.tee 23
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 23
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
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
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i64.load offset=8
        local.tee 24
        i64.const 32
        i64.shr_u
        local.tee 25
        i64x2.splat
        local.get 24
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 25
        i32.wrap_i64
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 4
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
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 21
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 21
        i32.wrap_i64
        local.tee 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        v128.load align=8
        local.tee 9
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
        local.tee 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
        local.get 22
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.replace_lane 0
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        local.get 1
        i32x4.replace_lane 0
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 4
        i32x4.extract_lane 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 23
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 18
        i32.load offset=8
        local.tee 15
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 15
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 15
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
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 9
        i32x4.extract_lane 2
        local.tee 1
        i16x8.splat
        local.get 24
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.tee 15
        i16x8.replace_lane 0
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 15
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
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
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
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
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 18
        i32.const 16
        i32.add
        local.set 18
        local.get 19
        i32.const 1
        i32.add
        local.tee 19
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8990
  ;; Public source: uloc_forLanguageTag | third_party/externals/icu/source/common/uloc_tag.cpp | match: exact
  ;; Initial table slot: 4374
  (func $fn_8990 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 4
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const -1
      local.get 6
      i32.const 8
      i32.add
      local.get 1
      local.get 2
      call $fn_2002
      local.tee 0
      local.get 3
      local.get 4
      call $fn_5037
      block  ;; label = @2
        local.get 4
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.set 5
        local.get 0
        i32.load8_u offset=20
        if  ;; label = @3
          local.get 4
          i32.const 15
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        local.get 5
        local.get 4
        call $fn_1488
        local.set 5
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8991
  ;; Initial table slot: 115
  (func $fn_8991 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 19
      local.get 2
      i32.add
      local.set 25
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 4
          i32.shl
          i32.add
          local.tee 22
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 25
          local.get 0
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 23
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 19
          local.get 23
          i32.lt_u
          local.get 0
          local.get 2
          local.get 22
          i32.add
          i32.lt_u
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
          local.get 19
          local.get 3
          i32.const 2147483646
          i32.and
          local.tee 24
          i32.const 4
          i32.shl
          local.tee 2
          i32.add
          local.set 23
          local.get 2
          local.get 25
          i32.add
          local.set 22
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 26
            i32.const 3
            i32.shl
            i32.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 1
            local.get 26
            i32.const 4
            i32.shl
            local.tee 20
            i32.add
            local.tee 21
            v128.load align=8
            local.tee 5
            local.get 21
            v128.load offset=16 align=8
            local.tee 6
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 8
            i32.const 32
            i64x2.shr_u
            local.tee 10
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 11
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 10
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 10
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 10
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 19
            local.get 20
            i32.add
            local.tee 21
            v128.load align=8
            local.tee 10
            local.get 21
            v128.load offset=16 align=8
            local.tee 11
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 17
            i32.const 32
            i64x2.shr_u
            local.tee 9
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 12
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 9
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 9
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 9
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 9
            f32x4.add
            local.get 9
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 20
            local.get 25
            i32.add
            local.tee 20
            v128.load align=8
            local.tee 9
            local.get 20
            v128.load offset=16 align=8
            local.tee 12
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            local.tee 18
            i32.const 32
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 13
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 5
            local.get 6
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 13
            i32.const 32
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 14
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 10
            local.get 11
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 14
            i32.const 32
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 15
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            local.get 12
            i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
            local.tee 15
            i32.const 32
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 16
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            i32.const 48
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 17
            i32.const 48
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 18
            i32.const 48
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 13
            i32.const 48
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 14
            i32.const 48
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            i32.const 48
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 7
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 4
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 16
            f32x4.abs
            v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
            i32x4.min_u
            local.tee 7
            v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.pmax
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.and
            local.tee 16
            i32.const 13
            i32x4.shr_u
            local.get 7
            local.get 16
            f32x4.add
            i32x4.add
            v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.or
            local.get 4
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
            local.tee 7
            i32.const 13
            i32x4.shr_u
            local.get 4
            local.get 7
            f32x4.add
            i32x4.add
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
            i32x4.add
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
            i32.const 32
            i64x2.shl
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            i32.const 16
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 17
            i32.const 16
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 18
            i32.const 16
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 13
            i32.const 16
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 14
            i32.const 16
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            local.tee 4
            f32x4.add
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 15
            i32.const 16
            i64x2.shr_u
            local.tee 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 4
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 4
            i32x4.extract_lane 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 4
            i32x4.extract_lane 2
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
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
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            f32x4.add
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 8
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 5
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 20
            i16x8.splat
            local.get 6
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 21
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 20
            i32x4.splat
            local.get 21
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 20
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 21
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
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 10
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 20
            i16x8.splat
            local.get 11
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 21
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 20
            i32x4.splat
            local.get 21
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 20
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 21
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
            local.get 4
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 20
            i16x8.splat
            local.get 12
            i64x2.extract_lane 0
            i32.wrap_i64
            local.tee 21
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 4
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 20
            i32x4.splat
            local.get 21
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 20
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 21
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
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 5
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 20
            i16x8.splat
            local.get 6
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 21
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 20
            i32x4.splat
            local.get 21
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 20
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 21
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
            local.get 10
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 20
            i16x8.splat
            local.get 11
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 21
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 20
            i32x4.splat
            local.get 21
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 20
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 21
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
            f32x4.add
            local.get 5
            f32x4.add
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 20
            i16x8.splat
            local.get 12
            i64x2.extract_lane 1
            i32.wrap_i64
            local.tee 21
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 5
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 20
            i32x4.splat
            local.get 21
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 20
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 21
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
            f32x4.add
            v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
            f32x4.mul
            local.tee 5
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
            v128.and
            v128.or
            local.get 5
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
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            v128.or
            local.get 8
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
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
            i32x4.add
            v128.or
            i64x2.extend_low_i32x4_u
            v128.or
            v128.store align=8
            local.get 26
            i32.const 2
            i32.add
            local.tee 26
            local.get 24
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 24
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 25
        local.set 22
        local.get 19
        local.set 23
      end
      loop  ;; label = @2
        local.get 0
        local.get 24
        i32.const 3
        i32.shl
        i32.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i64.load
        local.tee 27
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 27
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        local.get 23
        i64.load
        local.tee 28
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 28
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 22
        i64.load
        local.tee 29
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 29
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 2
        i64.load offset=8
        local.tee 30
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 30
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        local.get 23
        i64.load offset=8
        local.tee 31
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 31
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 22
        i32.const 8
        i32.add
        i64.load
        local.tee 32
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 32
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        f32x4.add
        v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
        f32x4.mul
        local.tee 5
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 5
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 5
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
        local.tee 5
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 5
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 27
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 27
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        local.get 28
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 28
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 29
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 29
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 30
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 30
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        local.get 31
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        i16x8.splat
        local.get 31
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 1
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 1
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 22
        i32.load offset=8
        local.tee 1
        i16x8.splat
        local.get 32
        i32.wrap_i64
        i32.const 16
        i32.shr_u
        local.tee 19
        i16x8.replace_lane 0
        local.tee 6
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 6
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 19
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 1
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
        f32x4.add
        v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
        f32x4.mul
        local.tee 5
        i32x4.extract_lane 0
        i32.const -2147483648
        i32.and
        local.get 5
        i32x4.extract_lane 1
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 5
        f32x4.abs
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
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
        local.tee 5
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 5
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 22
        i32.const 16
        i32.add
        local.set 22
        local.get 23
        i32.const 16
        i32.add
        local.set 23
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 24
        i32.const 1
        i32.add
        local.tee 24
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8992
  ;; Public source: uenum_unextDefault | third_party/externals/icu/source/common/uenum.cpp | match: exact
  ;; Initial table slot: 3843
  (func $fn_8992 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.get 2
          local.get 3
          call_indirect (type 5)
          local.tee 8
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=12
          local.tee 7
          i32.const 1
          i32.shl
          local.set 5
          block  ;; label = @4
            local.get 0
            block (result i32)  ;; label = @5
              local.get 0
              i32.load
              local.tee 3
              if  ;; label = @6
                local.get 3
                i32.load
                local.get 5
                i32.const 2
                i32.add
                i32.ge_s
                br_if 2 (;@4;)
                local.get 3
                local.get 5
                i32.const 14
                i32.add
                call $fn_491
                br 1 (;@5;)
              end
              local.get 5
              i32.const 14
              i32.add
              call $fn_228
            end
            local.tee 3
            i32.store
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            local.get 5
            i32.const 10
            i32.add
            i32.store
            local.get 4
            i32.load offset=12
            local.set 7
          end
          local.get 8
          local.get 3
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.const 1
          i32.add
          call $fn_1721
          br 2 (;@1;)
        end
        local.get 2
        i32.const 16
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 7
      i32.store
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.load offset=12
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 8993
  ;; Public source: icu::CharStringByteSink::GetAppendBuffer(int, int, char*, int, int*) | third_party/externals/icu/source/common/bytesinkutil.cpp | match: likely
  ;; Initial table slot: 3808
  (func $fn_8993 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 4
      i32.le_s
      local.get 1
      i32.const 0
      i32.gt_s
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 5
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      i32.const 0
      i32.store offset=12
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 12
            i32.add
            local.tee 8
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=4
            local.get 0
            i32.load offset=52
            local.tee 7
            i32.const -1
            i32.xor
            i32.add
            local.tee 9
            i32.le_s
            if  ;; label = @5
              local.get 5
              local.get 9
              i32.store
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            local.get 7
            i32.add
            i32.const 1
            i32.add
            local.get 2
            local.get 7
            i32.add
            i32.const 1
            i32.add
            local.get 8
            call $fn_1719
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=4
            local.get 0
            i32.load offset=52
            i32.const -1
            i32.xor
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 5
          i32.const 0
          i32.store
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.get 0
        i32.load offset=52
        i32.add
      end
      local.set 1
      local.get 6
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.store
      local.get 3
      local.set 1
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8994
  ;; Initial table slot: 114
  (func $fn_8994 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i64.load
      local.tee 15
      i64.const 32
      i64.shr_u
      i64x2.splat
      local.get 15
      i64.const 48
      i64.shr_u
      i64x2.replace_lane 1
      local.tee 6
      local.get 15
      i64x2.splat
      local.tee 4
      i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
      local.get 4
      local.get 15
      i64.const 16
      i64.shr_u
      local.tee 16
      i64x2.replace_lane 1
      i32x4.extract_lane 2
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 4
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 6
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
      local.get 15
      i32.wrap_i64
      i32x4.replace_lane 0
      local.get 16
      i32.wrap_i64
      i32x4.replace_lane 1
      i32.const 16
      i32x4.shl
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 4
      i32x4.extend_low_i16x8_u
      local.tee 6
      f32x4.convert_i32x4_u
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 6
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
      local.set 4
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 8
        i32.add
        local.tee 19
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 19
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        local.set 6
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        local.set 7
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.set 9
        local.get 1
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 2
        i32.const 4
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 18
          i32.const 3
          i32.shl
          i32.add
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 19
          local.get 18
          i32.const 4
          i32.shl
          i32.add
          local.tee 20
          v128.load align=8
          local.tee 8
          local.get 20
          v128.load offset=16 align=8
          local.tee 11
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 12
          i32.const 32
          i64x2.shr_u
          local.tee 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i32x4.extract_lane 2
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
          local.tee 6
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          local.get 11
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 14
          i32.const 32
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 13
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 12
          i32.const 48
          i64x2.shr_u
          local.tee 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i32x4.extract_lane 2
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
          local.tee 7
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i32.const 48
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          local.get 7
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 5
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 13
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 10
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 13
          i32.const 13
          i32x4.shr_u
          local.get 10
          local.get 13
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 5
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
          local.tee 10
          i32.const 13
          i32x4.shr_u
          local.get 5
          local.get 10
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 12
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 5
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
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
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i32.const 16
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 12
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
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
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          local.get 9
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 20
          i16x8.splat
          local.get 11
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 21
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 20
          i32x4.splat
          local.get 21
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 20
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 21
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 9
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 20
          i16x8.splat
          local.get 11
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 21
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 20
          i32x4.splat
          local.get 21
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 20
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 21
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 8
          f32x4.add
          local.get 8
          f32x4.add
          local.get 9
          f32x4.add
          v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
          f32x4.mul
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 8
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 8
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 11
          i32.const 13
          i32x4.shr_u
          local.get 8
          local.get 11
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 5
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 8
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 11
          i32.const 13
          i32x4.shr_u
          local.get 8
          local.get 11
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 18
          i32.const 2
          i32.add
          local.tee 18
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 9
        local.get 4
        i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
        local.get 6
        i32x4.extract_lane 1
        i32x4.replace_lane 2
        local.get 7
        i32x4.extract_lane 1
        i32x4.replace_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=8
        local.tee 16
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 18
        i16x8.splat
        local.get 16
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 7
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 18
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 6
        f32x4.add
        local.get 6
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=16
        local.tee 15
        i64.const 32
        i64.shr_u
        i64x2.splat
        local.get 15
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 7
        local.get 15
        i64x2.splat
        local.tee 6
        i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
        local.get 6
        local.get 15
        i64.const 16
        i64.shr_u
        local.tee 17
        i64x2.replace_lane 1
        i32x4.extract_lane 2
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
        local.get 15
        i32.wrap_i64
        i32x4.replace_lane 0
        local.get 17
        i32.wrap_i64
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 6
        i32x4.extend_low_i16x8_u
        local.tee 7
        f32x4.convert_i32x4_u
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 7
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 7
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 7
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 7
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 7
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 9
        i32.const 13
        i32x4.shr_u
        local.get 7
        local.get 9
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 7
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 7
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 4
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 16
        i32.wrap_i64
        local.tee 18
        i16x8.splat
        local.get 16
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 4
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 18
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 18
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        local.get 4
        f32x4.add
        local.get 6
        f32x4.add
        v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
        f32x4.mul
        local.tee 4
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        local.get 4
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 4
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
        local.tee 7
        i32.const 13
        i32x4.shr_u
        local.get 4
        local.get 7
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 4
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 6
        local.set 4
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8995
  ;; Public source: icu::CharStringByteSink::Append(char const*, int) | third_party/externals/icu/source/common/bytesinkutil.cpp | match: exact
  ;; Initial table slot: 3807
  (func $fn_8995 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    call $fn_278
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8996
  ;; Public source: icu::CheckedArrayByteSink::GetAppendBuffer(int, int, char*, int, int*) | third_party/externals/icu/source/common/bytestream.cpp | match: exact
  ;; Initial table slot: 3802
  (func $fn_8996 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 4
    i32.le_s
    local.get 1
    i32.const 0
    i32.gt_s
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 5
      i32.const 0
      i32.store
      i32.const 0
      return
    end
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    i32.sub
    local.tee 2
    i32.le_s
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.store
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=12
      i32.add
      return
    end
    local.get 5
    local.get 4
    i32.store
    local.get 3)
  ;; Function 8997
  ;; Public source: icu::CheckedArrayByteSink::Append(char const*, int) | third_party/externals/icu/source/common/bytestream.cpp | match: exact
  ;; Initial table slot: 3801
  (func $fn_8997 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.const 2147483647
      i32.xor
      local.get 2
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=20
        local.get 0
        i32.const 2147483647
        i32.store offset=16
        return
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=16
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.sub
          local.tee 3
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=20
          local.get 3
          local.tee 2
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=4
        local.get 4
        i32.add
        local.tee 3
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        if  ;; label = @3
          local.get 3
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=12
        local.set 4
      end
      local.get 0
      local.get 2
      local.get 4
      i32.add
      i32.store offset=12
    end)
  ;; Function 8998
  ;; Public source: icu::CheckedArrayByteSink::Reset() | third_party/externals/icu/source/common/bytestream.cpp | match: exact
  ;; Initial table slot: 3804
  (func $fn_8998 (type 1) (param i32) (result i32)
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=20
    local.get 0)
  ;; Function 8999
  ;; Initial table slot: 113
  (func $fn_8999 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i64.load
      local.tee 25
      i64.const 32
      i64.shr_u
      i64x2.splat
      local.get 25
      i64.const 48
      i64.shr_u
      i64x2.replace_lane 1
      local.tee 6
      local.get 25
      i64x2.splat
      local.tee 5
      i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
      local.get 5
      local.get 25
      i64.const 16
      i64.shr_u
      local.tee 26
      i64x2.replace_lane 1
      i32x4.extract_lane 2
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 5
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 6
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
      local.get 25
      i32.wrap_i64
      i32x4.replace_lane 0
      local.get 26
      i32.wrap_i64
      i32x4.replace_lane 1
      i32.const 16
      i32x4.shl
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 5
      i32x4.extend_low_i16x8_u
      local.tee 6
      f32x4.convert_i32x4_u
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 6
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
      local.get 1
      local.get 2
      i32.add
      local.tee 21
      i64.load
      local.tee 25
      i64.const 32
      i64.shr_u
      i64x2.splat
      local.get 25
      i64.const 48
      i64.shr_u
      i64x2.replace_lane 1
      local.tee 6
      local.get 25
      i64x2.splat
      local.tee 5
      i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
      local.get 5
      local.get 25
      i64.const 16
      i64.shr_u
      local.tee 26
      i64x2.replace_lane 1
      i32x4.extract_lane 2
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 5
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 6
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
      local.get 25
      i32.wrap_i64
      i32x4.replace_lane 0
      local.get 26
      i32.wrap_i64
      i32x4.replace_lane 1
      i32.const 16
      i32x4.shl
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 5
      i32x4.extend_low_i16x8_u
      local.tee 6
      f32x4.convert_i32x4_u
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 6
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
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 8
        i32.add
        local.tee 24
        local.tee 2
        i32.add
        local.tee 19
        local.get 3
        i32.const 4
        i32.shl
        local.tee 20
        i32.add
        i32.lt_u
        local.get 19
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 23
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 23
        i32.lt_u
        local.get 0
        local.get 2
        local.get 20
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 21
        i32.const 8
        i32.add
        local.set 23
        local.get 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.set 9
        local.get 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        local.set 6
        local.get 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        local.set 7
        local.get 21
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 22
        i32.const 4
        i32.shl
        local.tee 2
        i32.add
        local.set 21
        local.get 1
        local.get 2
        i32.add
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 24
          local.get 2
          i32.const 4
          i32.shl
          local.tee 19
          i32.add
          local.tee 20
          v128.load align=8
          local.tee 8
          local.get 20
          v128.load offset=16 align=8
          local.tee 12
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 11
          i32.const 32
          i64x2.shr_u
          local.tee 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 13
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 19
          local.get 23
          i32.add
          local.tee 19
          v128.load align=8
          local.tee 13
          local.get 19
          v128.load offset=16 align=8
          local.tee 15
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 17
          i32.const 32
          i64x2.shr_u
          local.tee 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i32x4.extract_lane 2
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
          f32x4.add
          local.tee 6
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          local.get 12
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 18
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 14
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 15
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 14
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 16
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          i32.const 48
          i64x2.shr_u
          local.tee 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i32x4.extract_lane 2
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
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          i32.const 48
          i64x2.shr_u
          local.tee 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i32x4.extract_lane 2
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
          f32x4.add
          local.tee 7
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 18
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          f32x4.add
          local.get 7
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 4
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 16
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 10
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 16
          i32.const 13
          i32x4.shr_u
          local.get 10
          local.get 16
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 4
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
          local.tee 10
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 10
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          i32.const 16
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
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
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 17
          i32.const 16
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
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
          f32x4.add
          local.tee 5
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 18
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 11
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 11
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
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
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          local.get 9
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 19
          i16x8.splat
          local.get 12
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 20
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 19
          i32x4.splat
          local.get 20
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 19
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 20
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 19
          i16x8.splat
          local.get 15
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 20
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 19
          i32x4.splat
          local.get 20
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 19
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 20
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 9
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 19
          i16x8.splat
          local.get 12
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 20
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 19
          i32x4.splat
          local.get 20
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 19
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 20
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 8
          local.get 8
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 19
          i16x8.splat
          local.get 15
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 20
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 19
          i32x4.splat
          local.get 20
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 19
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 20
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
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
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 8
          f32x4.add
          local.get 8
          f32x4.add
          f32x4.add
          local.get 9
          f32x4.add
          v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
          f32x4.mul
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 8
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 8
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 12
          i32.const 13
          i32x4.shr_u
          local.get 8
          local.get 12
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 8
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 12
          i32.const 13
          i32x4.shr_u
          local.get 8
          local.get 12
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 22
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 22
        i32.eq
        br_if 1 (;@1;)
        local.get 9
        local.get 5
        i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
        local.get 6
        f32x4.extract_lane 1
        f32x4.replace_lane 2
        local.get 7
        f32x4.extract_lane 1
        f32x4.replace_lane 3
        local.set 5
      end
      loop  ;; label = @2
        local.get 0
        local.get 22
        i32.const 3
        i32.shl
        i32.add
        local.get 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=8
        local.tee 26
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 20
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        i32x4.splat
        local.get 26
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 23
        i32.const 32767
        i32.and
        local.tee 19
        i32.const 31743
        i32.gt_u
        i32x4.replace_lane 1
        i32.const 31
        i32x4.shl
        i32.const 31
        i32x4.shr_s
        v128.bitselect
        local.get 20
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 23
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        f32x4.splat
        local.get 19
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        f32x4.replace_lane 1
        local.get 2
        i32.const 13
        i32.shl
        i32x4.splat
        local.get 19
        i32.const 13
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 2
        i16x8.splat
        local.get 19
        i16x8.replace_lane 1
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 6
        local.get 6
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 21
        i64.load offset=8
        local.tee 27
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 27
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        local.tee 7
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 6
        f32x4.add
        local.get 6
        f32x4.add
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=16
        local.tee 25
        i64.const 32
        i64.shr_u
        i64x2.splat
        local.get 25
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 7
        local.get 25
        i64x2.splat
        local.tee 6
        i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
        local.get 6
        local.get 25
        i64.const 16
        i64.shr_u
        local.tee 28
        i64x2.replace_lane 1
        i32x4.extract_lane 2
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
        local.get 25
        i32.wrap_i64
        i32x4.replace_lane 0
        local.get 28
        i32.wrap_i64
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 6
        i32x4.extend_low_i16x8_u
        local.tee 7
        f32x4.convert_i32x4_u
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 7
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 21
        i64.load offset=16
        local.tee 25
        i64.const 32
        i64.shr_u
        i64x2.splat
        local.get 25
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 7
        local.get 25
        i64x2.splat
        local.tee 6
        i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
        local.get 6
        local.get 25
        i64.const 16
        i64.shr_u
        local.tee 28
        i64x2.replace_lane 1
        i32x4.extract_lane 2
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
        local.get 25
        i32.wrap_i64
        i32x4.replace_lane 0
        local.get 28
        i32.wrap_i64
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 6
        i32x4.extend_low_i16x8_u
        local.tee 7
        f32x4.convert_i32x4_u
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 7
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f32x4.add
        v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
        f32x4.mul
        local.tee 7
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 7
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 7
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 7
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 9
        i32.const 13
        i32x4.shr_u
        local.get 7
        local.get 9
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 7
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 7
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 26
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 26
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32.const 16
        i32.shl
        i32x4.splat
        local.get 19
        i32.const 16
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        local.tee 2
        f32.convert_i32_u
        f32x4.splat
        local.get 19
        i32.const 32767
        i32.and
        local.tee 19
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 2
        i32.const 13
        i32.shl
        i32x4.splat
        local.get 19
        i32.const 13
        i32.shl
        i32x4.replace_lane 1
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 5
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 27
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 27
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 19
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 19
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 19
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
        f32x4.add
        local.get 5
        f32x4.add
        f32x4.add
        local.get 6
        f32x4.add
        v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
        f32x4.mul
        local.tee 5
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        local.get 5
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 5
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
        local.tee 5
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 5
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 21
        i32.const 16
        i32.add
        local.set 21
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 6
        local.set 5
        local.get 22
        i32.const 1
        i32.add
        local.tee 22
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
