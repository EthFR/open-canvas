  ;; Function 8400
  ;; Public source: portable::inverted_CMYK_to_BGR1(unsigned int*, unsigned int const*, int) | src/core/SkSwizzler_opts.cpp | match: close
  ;; Initial table slot: 200
  (func $fn_8400 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          local.tee 8
          i32.add
          local.get 1
          local.get 8
          i32.add
          v128.load align=4
          local.tee 3
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          i32.const 24
          i32x4.shr_u
          local.tee 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 16
          i32x4.shl
          local.get 3
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 3
          i32x4.extend_low_i16x8_u
          v128.or
          local.get 3
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 3
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 3
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 3
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 3
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 6
        i32.const 255
        i32.and
        local.get 6
        i32.const 24
        i32.shr_u
        local.tee 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 16
        i32.shl
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.or
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 8
        i32.shl
        i32.const 65280
        i32.and
        i32.add
        i32.const -16777216
        i32.or
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8401
  ;; Public source: hb_ot_map_builder_t::feature_info_t::cmp(void const*, void const*) | third_party/externals/harfbuzz/src/hb-ot-map.cc | match: exact
  ;; Initial table slot: 4484
  (func $fn_8401 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 2
    local.get 1
    i32.load
    local.tee 3
    i32.ne
    if  ;; label = @1
      i32.const -1
      i32.const 1
      local.get 2
      local.get 3
      i32.lt_u
      select
      return
    end
    i32.const -1
    local.set 2
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    i32.load offset=4
    local.tee 1
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      i32.gt_u
    else
      i32.const -1
    end)
  ;; Function 8402
  ;; Public source: portable::inverted_CMYK_to_RGB1(unsigned int*, unsigned int const*, int) | src/core/SkSwizzler_opts.cpp | match: close
  ;; Initial table slot: 199
  (func $fn_8402 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          local.tee 8
          i32.add
          local.get 1
          local.get 8
          i32.add
          v128.load align=4
          local.tee 3
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          i32.const 24
          i32x4.shr_u
          local.tee 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 16
          i32x4.shl
          local.get 3
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 3
          i32x4.extend_low_i16x8_u
          v128.or
          local.get 3
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 3
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 3
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 3
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 3
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          i32x4.add
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 6
        i32.const 24
        i32.shr_u
        local.tee 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 16
        i32.shl
        local.get 6
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.or
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 8
        i32.shl
        i32.const 65280
        i32.and
        i32.add
        i32.const -16777216
        i32.or
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8403
  ;; Public source: portable::grayA_to_rgbA(unsigned int*, unsigned char const*, int) | src/core/SkSwizzler_opts.cpp | match: close
  ;; Initial table slot: 198
  (func $fn_8403 (type 4) (param i32 i32 i32)
    (local v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 6
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 6
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.const 2147483644
        i32.and
        local.tee 5
        i32.const 1
        i32.shl
        i32.add
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          v128.load64_zero align=1
          local.tee 3
          local.get 3
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          local.tee 4
          i32x4.extend_low_i16x8_u
          i32.const 24
          i32x4.shl
          local.get 4
          local.get 3
          local.get 3
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extmul_low_i16x8_u
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 3
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 3
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 1
          local.get 3
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 3
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 3
          i32x4.extend_low_i16x8_u
          local.tee 3
          v128.or
          local.get 3
          v128.const i32x4 0x00010100 0x00010100 0x00010100 0x00010100
          i32x4.mul
          i32x4.add
          v128.store align=4
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        i32.load8_u offset=1
        local.tee 1
        i32.const 24
        i32.shl
        local.get 1
        local.get 6
        i32.load8_u
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        local.tee 1
        i32.or
        local.get 1
        i32.const 65792
        i32.mul
        i32.add
        i32.store
        local.get 6
        i32.const 2
        i32.add
        local.set 6
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8404
  ;; Public source: portable::grayA_to_RGBA(unsigned int*, unsigned char const*, int) | src/core/SkSwizzler_opts.cpp | match: exact
  ;; Initial table slot: 197
  (func $fn_8404 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.const 2147483644
        i32.and
        local.tee 4
        i32.const 1
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load64_zero align=1
          local.tee 8
          local.get 7
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 7
          i32.const 8
          i32x4.shl
          local.get 7
          i32.const 16
          i32x4.shl
          v128.or
          local.get 8
          local.get 7
          i8x16.shuffle 1 0 0 0 3 0 0 0 5 0 0 0 7 0 0 0
          i32.const 24
          i32x4.shl
          v128.or
          local.get 7
          v128.or
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.or
      local.set 1
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        i32.load8_u
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 16
        i32.shl
        i32.or
        local.get 3
        i32.load8_u offset=1
        i32.const 24
        i32.shl
        i32.or
        local.get 4
        i32.or
        i32.store
        local.get 1
        local.set 4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
      end
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 4
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 3
        i32.load8_u
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 16
        i32.shl
        i32.or
        local.get 3
        i32.load8_u offset=1
        i32.const 24
        i32.shl
        i32.or
        local.get 1
        i32.or
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.get 3
        i32.load8_u offset=2
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 16
        i32.shl
        i32.or
        local.get 3
        i32.load8_u offset=3
        i32.const 24
        i32.shl
        i32.or
        local.get 1
        i32.or
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 4
        i32.const 2
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8405
  ;; Public source: portable::RGBA_to_BGRA(unsigned int*, unsigned int const*, int) | src/core/SkSwizzler_opts.cpp | match: exact
  ;; Initial table slot: 191
  (func $fn_8405 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          local.get 1
          local.get 4
          i32.add
          v128.load align=4
          local.tee 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 6
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          v128.or
          local.get 6
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.or
      local.set 4
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 3
        i32.add
        local.get 1
        local.get 3
        i32.add
        i32.load
        local.tee 3
        i32.const 16
        i32.shl
        i32.const 16711680
        i32.and
        local.get 3
        i32.const -16711936
        i32.and
        i32.or
        local.get 3
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store
        local.get 4
        local.set 3
      end
      local.get 2
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.get 1
        local.get 5
        i32.add
        i32.load
        local.tee 4
        i32.const 16
        i32.shl
        i32.const 16711680
        i32.and
        local.get 4
        i32.const -16711936
        i32.and
        i32.or
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store
        local.get 0
        local.get 5
        i32.const 4
        i32.add
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.add
        i32.load
        local.tee 4
        i32.const 16
        i32.shl
        i32.const 16711680
        i32.and
        local.get 4
        i32.const -16711936
        i32.and
        i32.or
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.store
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8406
  ;; Public source: portable::RGBA_to_bgrA(unsigned int*, unsigned int const*, int) | src/core/SkSwizzler_opts.cpp | match: close
  ;; Initial table slot: 193
  (func $fn_8406 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          local.tee 8
          i32.add
          local.get 1
          local.get 8
          i32.add
          v128.load align=4
          local.tee 3
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.and
          local.get 3
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          i32.const 24
          i32x4.shr_u
          local.tee 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 3
          i32x4.extend_low_i16x8_u
          v128.or
          local.get 3
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          v128.or
          local.get 3
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 3
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 3
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 3
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 3
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 6
        i32.const -16777216
        i32.and
        local.get 6
        i32.const 24
        i32.shr_u
        local.tee 8
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.or
        local.get 6
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 16
        i32.shl
        i32.const 16711680
        i32.and
        i32.or
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 8
        i32.shl
        i32.const 65280
        i32.and
        i32.or
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8407
  ;; Initial table slot: 4479
  (func $fn_8407 (type 1) (param i32) (result i32)
    local.get 0
    i32.load16_u offset=16
    i32.const 2079
    i32.and
    i32.const 2049
    i32.eq)
  ;; Function 8408
  ;; Public source: portable::RGBA_to_rgbA(unsigned int*, unsigned int const*, int) | src/core/SkSwizzler_opts.cpp | match: close
  ;; Initial table slot: 192
  (func $fn_8408 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          local.tee 8
          i32.add
          local.get 1
          local.get 8
          i32.add
          v128.load align=4
          local.tee 3
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.and
          local.get 3
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 3
          i32.const 24
          i32x4.shr_u
          local.tee 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 1
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 3
          i32x4.extend_low_i16x8_u
          v128.or
          local.get 3
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 4
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 4
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 4
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 4
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          v128.or
          local.get 3
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          i32x4.mul
          local.get 3
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0x007f007f 0x007f007f 0x007f007f 0x007f007f
          i16x8.add
          local.tee 3
          i16x8.extract_lane_u 0
          i32.const 255
          i32.div_u
          i16x8.splat
          local.get 3
          i16x8.extract_lane_u 1
          i32.const 255
          i32.div_u
          i16x8.replace_lane 2
          local.get 3
          i16x8.extract_lane_u 2
          i32.const 255
          i32.div_u
          i16x8.replace_lane 4
          local.get 3
          i16x8.extract_lane_u 3
          i32.const 255
          i32.div_u
          i16x8.replace_lane 6
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 6
        i32.const -16777216
        i32.and
        local.get 6
        i32.const 24
        i32.shr_u
        local.tee 8
        local.get 6
        i32.const 255
        i32.and
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.or
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 16
        i32.shl
        i32.const 16711680
        i32.and
        i32.or
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 127
        i32.add
        i32.const 65535
        i32.and
        i32.const 255
        i32.div_u
        i32.const 8
        i32.shl
        i32.const 65280
        i32.and
        i32.or
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8409
  ;; Public source: hb_aat_map_builder_t::feature_info_t::cmp(void const*, void const*) | third_party/externals/harfbuzz/src/hb-aat-map.cc | match: exact
  ;; Initial table slot: 4478
  (func $fn_8409 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 2
    local.get 1
    i32.load
    local.tee 3
    i32.ne
    if  ;; label = @1
      i32.const -1
      i32.const 1
      local.get 2
      local.get 3
      i32.lt_s
      select
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.xor
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const -1
      i32.const 1
      local.get 2
      local.get 3
      i32.gt_s
      select
      return
    end
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 1
    i32.load offset=12
    local.tee 1
    i32.gt_u
    local.get 0
    local.get 1
    i32.lt_u
    i32.sub)
  ;; Function 8410
  ;; Public source: hb_aat_map_builder_t::feature_event_t::cmp(void const*, void const*) | third_party/externals/harfbuzz/src/hb-aat-map.cc | match: exact
  ;; Initial table slot: 4477
  (func $fn_8410 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      local.get 1
      i32.load
      local.tee 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.gt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 0
      i32.load8_u offset=4
      local.tee 3
      local.get 1
      i32.load8_u offset=4
      local.tee 4
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      local.get 3
      local.get 4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.load offset=8
      local.tee 3
      i32.ne
      if  ;; label = @2
        i32.const -1
        i32.const 1
        local.get 2
        local.get 3
        i32.lt_s
        select
        return
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=16
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 2
        local.get 0
        i32.load offset=12
        local.tee 3
        i32.xor
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const -1
        i32.const 1
        local.get 2
        local.get 3
        i32.gt_s
        select
        return
      end
      local.get 0
      i32.load offset=20
      local.tee 0
      local.get 1
      i32.load offset=20
      local.tee 1
      i32.gt_u
      local.get 0
      local.get 1
      i32.lt_u
      i32.sub
      local.set 2
    end
    local.get 2)
  ;; Function 8411
  ;; Public source: portable::rect_memset64(unsigned long long*, unsigned long long, int, unsigned long, int) | src/core/SkMemset_opts.cpp | match: exact
  ;; Initial table slot: 190
  (func $fn_8411 (type 155) (param i32 i64 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 2
        i32.const -2147483647
        i32.and
        i32.const 2
        i32.or
        i32.const 3
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 2
          i32.sub
          local.tee 8
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.add
          i32.const 7
          i32.and
          local.set 9
          local.get 8
          i32.const 14
          i32.and
          i32.const 14
          i32.eq
          local.set 10
          loop  ;; label = @4
            i32.const 0
            local.set 7
            local.get 2
            local.set 6
            local.get 0
            local.set 5
            local.get 10
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 1
                i64.store offset=8 align=1
                local.get 5
                local.get 1
                i64.store align=1
                local.get 6
                i32.const 2
                i32.sub
                local.set 6
                local.get 5
                i32.const 16
                i32.add
                local.set 5
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 14
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 1
                i64.store offset=120 align=1
                local.get 5
                local.get 1
                i64.store offset=112 align=1
                local.get 5
                local.get 1
                i64.store offset=104 align=1
                local.get 5
                local.get 1
                i64.store offset=96 align=1
                local.get 5
                local.get 1
                i64.store offset=88 align=1
                local.get 5
                local.get 1
                i64.store offset=80 align=1
                local.get 5
                local.get 1
                i64.store offset=72 align=1
                local.get 5
                local.get 1
                i64.store offset=64 align=1
                local.get 5
                local.get 1
                i64.store offset=56 align=1
                local.get 5
                local.get 1
                i64.store offset=48 align=1
                local.get 5
                local.get 1
                i64.store offset=40 align=1
                local.get 5
                local.get 1
                i64.store offset=32 align=1
                local.get 5
                local.get 1
                i64.store offset=24 align=1
                local.get 5
                local.get 1
                i64.store offset=16 align=1
                local.get 5
                local.get 1
                i64.store offset=8 align=1
                local.get 5
                local.get 1
                i64.store align=1
                local.get 5
                i32.const 128
                i32.add
                local.set 5
                local.get 6
                i32.const 18
                i32.sub
                local.get 6
                i32.const 16
                i32.sub
                local.set 6
                i32.const -4
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 3
            i32.add
            local.set 0
            local.get 4
            i32.const 1
            i32.gt_u
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 2
        i32.const 2
        i32.sub
        local.tee 8
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.set 9
        local.get 8
        i32.const 14
        i32.and
        i32.const 14
        i32.eq
        local.set 10
        loop  ;; label = @3
          i32.const 0
          local.set 7
          local.get 2
          local.set 6
          local.get 0
          local.set 5
          local.get 10
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i64.store offset=8 align=1
              local.get 5
              local.get 1
              i64.store align=1
              local.get 6
              i32.const 2
              i32.sub
              local.set 6
              local.get 5
              i32.const 16
              i32.add
              local.set 5
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          i32.const 14
          i32.ge_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i64.store offset=120 align=1
              local.get 5
              local.get 1
              i64.store offset=112 align=1
              local.get 5
              local.get 1
              i64.store offset=104 align=1
              local.get 5
              local.get 1
              i64.store offset=96 align=1
              local.get 5
              local.get 1
              i64.store offset=88 align=1
              local.get 5
              local.get 1
              i64.store offset=80 align=1
              local.get 5
              local.get 1
              i64.store offset=72 align=1
              local.get 5
              local.get 1
              i64.store offset=64 align=1
              local.get 5
              local.get 1
              i64.store offset=56 align=1
              local.get 5
              local.get 1
              i64.store offset=48 align=1
              local.get 5
              local.get 1
              i64.store offset=40 align=1
              local.get 5
              local.get 1
              i64.store offset=32 align=1
              local.get 5
              local.get 1
              i64.store offset=24 align=1
              local.get 5
              local.get 1
              i64.store offset=16 align=1
              local.get 5
              local.get 1
              i64.store offset=8 align=1
              local.get 5
              local.get 1
              i64.store align=1
              local.get 5
              i32.const 128
              i32.add
              local.set 5
              local.get 6
              i32.const 18
              i32.sub
              local.get 6
              i32.const 16
              i32.sub
              local.set 6
              i32.const -4
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 1
          i64.store
          local.get 0
          local.get 3
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.gt_u
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 7
        i32.and
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 1
          i64.store
          local.get 0
          local.get 3
          i32.add
          local.set 0
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        i64.store
        local.get 0
        local.get 3
        i32.add
        local.set 0
        local.get 5
        i32.const 9
        i32.sub
        local.get 5
        i32.const 8
        i32.sub
        local.set 5
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8412
  ;; Public source: portable::rect_memset32(unsigned int*, unsigned int, int, unsigned long, int) | src/core/SkMemset_opts.cpp | match: exact
  ;; Initial table slot: 189
  (func $fn_8412 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.ge_s
      if  ;; label = @2
        local.get 2
        i32.const -2147483645
        i32.and
        i32.const 4
        i32.or
        i32.const 4
        i32.le_s
        if  ;; label = @3
          local.get 2
          i32.const 4
          i32.sub
          local.tee 8
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.add
          i32.const 3
          i32.and
          local.set 9
          local.get 8
          i32.const 12
          i32.and
          i32.const 12
          i32.eq
          local.set 10
          loop  ;; label = @4
            i32.const 0
            local.set 7
            local.get 2
            local.set 6
            local.get 0
            local.set 5
            local.get 10
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 1
                i32.store offset=12 align=1
                local.get 5
                local.get 1
                i32.store offset=8 align=1
                local.get 5
                local.get 1
                i32.store offset=4 align=1
                local.get 5
                local.get 1
                i32.store align=1
                local.get 6
                i32.const 4
                i32.sub
                local.set 6
                local.get 5
                i32.const 16
                i32.add
                local.set 5
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 12
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 1
                i32.store offset=60 align=1
                local.get 5
                local.get 1
                i32.store offset=56 align=1
                local.get 5
                local.get 1
                i32.store offset=52 align=1
                local.get 5
                local.get 1
                i32.store offset=48 align=1
                local.get 5
                local.get 1
                i32.store offset=44 align=1
                local.get 5
                local.get 1
                i32.store offset=40 align=1
                local.get 5
                local.get 1
                i32.store offset=36 align=1
                local.get 5
                local.get 1
                i32.store offset=32 align=1
                local.get 5
                local.get 1
                i32.store offset=28 align=1
                local.get 5
                local.get 1
                i32.store offset=24 align=1
                local.get 5
                local.get 1
                i32.store offset=20 align=1
                local.get 5
                local.get 1
                i32.store offset=16 align=1
                local.get 5
                local.get 1
                i32.store offset=12 align=1
                local.get 5
                local.get 1
                i32.store offset=8 align=1
                local.get 5
                local.get 1
                i32.store offset=4 align=1
                local.get 5
                local.get 1
                i32.store align=1
                local.get 5
                i32.const -64
                i32.sub
                local.set 5
                local.get 6
                i32.const 20
                i32.sub
                local.get 6
                i32.const 16
                i32.sub
                local.set 6
                i32.const -8
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 3
            i32.add
            local.set 0
            local.get 4
            i32.const 1
            i32.gt_u
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 2
        local.get 2
        i32.const 3
        i32.and
        i32.const 0
        i32.ne
        i32.sub
        i32.const 3
        i32.sub
        local.tee 5
        local.get 2
        i32.const 2147483644
        i32.and
        i32.sub
        i32.const 4
        i32.add
        local.tee 11
        local.get 5
        i32.const 3
        i32.and
        local.tee 12
        i32.sub
        local.tee 9
        i32.const 2
        i32.shl
        local.set 13
        local.get 2
        i32.const 4
        i32.sub
        local.tee 10
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.add
        i32.const 3
        i32.and
        local.set 14
        local.get 1
        i32x4.splat
        local.set 16
        local.get 10
        i32.const 12
        i32.and
        i32.const 12
        i32.eq
        local.set 15
        loop  ;; label = @3
          local.get 2
          local.set 7
          local.get 0
          local.set 5
          i32.const 0
          local.set 6
          local.get 15
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=12 align=1
              local.get 5
              local.get 1
              i32.store offset=8 align=1
              local.get 5
              local.get 1
              i32.store offset=4 align=1
              local.get 5
              local.get 1
              i32.store align=1
              local.get 7
              i32.const 4
              i32.sub
              local.set 7
              local.get 5
              i32.const 16
              i32.add
              local.set 5
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          local.set 6
          local.get 10
          i32.const 12
          i32.ge_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=60 align=1
              local.get 5
              local.get 1
              i32.store offset=56 align=1
              local.get 5
              local.get 1
              i32.store offset=52 align=1
              local.get 5
              local.get 1
              i32.store offset=48 align=1
              local.get 5
              local.get 1
              i32.store offset=44 align=1
              local.get 5
              local.get 1
              i32.store offset=40 align=1
              local.get 5
              local.get 1
              i32.store offset=36 align=1
              local.get 5
              local.get 1
              i32.store offset=32 align=1
              local.get 5
              local.get 1
              i32.store offset=28 align=1
              local.get 5
              local.get 1
              i32.store offset=24 align=1
              local.get 5
              local.get 1
              i32.store offset=20 align=1
              local.get 5
              local.get 1
              i32.store offset=16 align=1
              local.get 5
              local.get 1
              i32.store offset=12 align=1
              local.get 5
              local.get 1
              i32.store offset=8 align=1
              local.get 5
              local.get 1
              i32.store offset=4 align=1
              local.get 5
              local.get 1
              i32.store align=1
              local.get 5
              i32.const -64
              i32.sub
              local.set 5
              local.get 7
              i32.const 20
              i32.sub
              local.get 7
              i32.const 16
              i32.sub
              local.tee 6
              local.set 7
              i32.const -8
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 11
              i32.const 4
              i32.lt_u
              if  ;; label = @6
                local.get 5
                local.set 7
                br 1 (;@5;)
              end
              local.get 5
              local.get 13
              i32.add
              local.set 7
              local.get 6
              local.get 9
              i32.sub
              local.set 6
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 5
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                local.get 16
                v128.store align=4
                local.get 8
                i32.const 4
                i32.add
                local.tee 8
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 12
              i32.eqz
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 7
              local.get 1
              i32.store
              local.get 7
              i32.const 4
              i32.add
              local.set 7
              local.get 6
              i32.const 1
              i32.gt_u
              local.get 6
              i32.const 1
              i32.sub
              local.set 6
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 3
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.gt_u
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 3
        i32.and
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 8
          br 1 (;@2;)
        end
        local.get 4
        local.set 8
        loop  ;; label = @3
          local.get 2
          local.set 5
          local.get 0
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.store
            local.get 6
            i32.const 4
            i32.add
            local.set 6
            local.get 5
            i32.const 1
            i32.gt_u
            local.get 5
            i32.const 1
            i32.sub
            local.set 5
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 3
          i32.add
          local.set 0
          local.get 8
          i32.const 1
          i32.sub
          local.set 8
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.set 5
        local.get 0
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 5
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 5
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 5
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 3
        i32.add
        local.set 0
        local.get 8
        i32.const 4
        i32.gt_s
        local.get 8
        i32.const 4
        i32.sub
        local.set 8
        br_if 0 (;@2;)
      end
    end)
