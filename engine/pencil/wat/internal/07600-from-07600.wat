  ;; Function 7600
  ;; Public source: SkSwizzler::onSetSampleX(int) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5403
  (func $fn_7600 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.store offset=56
    local.get 0
    local.get 0
    i32.load offset=64
    local.tee 6
    local.get 0
    i32.load offset=28
    local.get 1
    i32.div_s
    i32.mul
    local.tee 7
    i32.store offset=36
    i32.const 1
    local.set 4
    i32.const 1
    local.set 2
    local.get 0
    i32.load offset=40
    local.tee 5
    local.get 1
    i32.ge_s
    if  ;; label = @1
      local.get 5
      local.get 1
      i32.div_s
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=48
    local.get 0
    i32.load offset=44
    local.tee 8
    local.get 1
    i32.ge_s
    if  ;; label = @1
      local.get 8
      local.get 1
      i32.div_s
      local.set 4
    end
    local.get 0
    local.get 4
    i32.store offset=52
    local.get 1
    local.set 3
    local.get 0
    local.get 0
    i32.load offset=60
    local.get 0
    i32.load offset=24
    local.get 5
    local.get 8
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 5
      local.get 2
      i32.div_s
    else
      local.get 3
    end
    i32.const 2
    i32.div_s
    i32.add
    i32.mul
    i32.store offset=32
    block  ;; label = @1
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 6
      i32.mul
      local.tee 3
      local.get 2
      local.get 6
      i32.mul
      local.tee 2
      local.get 7
      i32.add
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 2
      i32.sub
      i32.store offset=36
    end
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 3
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 3
    local.get 0
    select
    local.get 1
    i32.const 1
    i32.ne
    select
    i32.store offset=16
    local.get 4)
  ;; Function 7601
  ;; Public source: portable::load_rgf16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 347
  (func $fn_7601 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load align=1
    local.tee 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    local.tee 5
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 6
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 5
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7602
  ;; Public source: swizzle_gray_to_565(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: likely
  ;; Initial table slot: 5413
  (func $fn_7602 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 1
      i32.const 0
      local.set 5
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 1
          i32.shl
          local.tee 9
          i32.add
          local.get 1
          i32.load8_u
          local.tee 6
          i32.const 8
          i32.shl
          i32.const 63488
          i32.and
          local.get 6
          i32.const 3
          i32.shr_u
          i32.or
          local.get 6
          i32.const 3
          i32.shl
          i32.const 2016
          i32.and
          i32.or
          i32.store16
          local.get 7
          local.get 9
          i32.add
          local.get 1
          local.get 4
          i32.add
          local.tee 6
          i32.load8_u
          local.tee 1
          i32.const 8
          i32.shl
          i32.const 63488
          i32.and
          local.get 1
          i32.const 3
          i32.shr_u
          i32.or
          local.get 1
          i32.const 3
          i32.shl
          i32.const 2016
          i32.and
          i32.or
          i32.store16
          local.get 5
          i32.const 2
          i32.add
          local.set 5
          local.get 4
          local.get 6
          i32.add
          local.set 1
          local.get 3
          i32.const 2
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.const 1
      i32.shl
      i32.add
      local.get 1
      i32.load8_u
      local.tee 0
      i32.const 8
      i32.shl
      i32.const 63488
      i32.and
      local.get 0
      i32.const 3
      i32.shr_u
      i32.or
      local.get 0
      i32.const 3
      i32.shl
      i32.const 2016
      i32.and
      i32.or
      i32.store16
    end)
  ;; Function 7603
  ;; Public source: fast_swizzle_gray_to_n32(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5412
  (func $fn_7603 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909832
    i32.load
    call_indirect (type 4))
  ;; Function 7604
  ;; Public source: swizzle_gray_to_n32(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5414
  (func $fn_7604 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 1
      i32.const 0
      local.set 5
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          local.get 1
          i32.load8_u
          local.tee 6
          local.get 6
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.const 16
          i32.shl
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 7
          local.get 9
          i32.add
          local.get 1
          local.get 4
          i32.add
          local.tee 6
          i32.load8_u
          local.tee 1
          local.get 1
          i32.const 8
          i32.shl
          i32.or
          local.get 1
          i32.const 16
          i32.shl
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 5
          i32.const 2
          i32.add
          local.set 5
          local.get 4
          local.get 6
          i32.add
          local.set 1
          local.get 3
          i32.const 2
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      local.get 1
      i32.load8_u
      local.tee 0
      local.get 0
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 16
      i32.shl
      i32.or
      i32.const -16777216
      i32.or
      i32.store
    end)
  ;; Function 7605
  ;; Public source: swizzle_bit_to_f16(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5411
  (func $fn_7605 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 3
    local.get 0
    i64.const 4323521613979991040
    i64.const 4323455642275676160
    local.get 1
    local.get 5
    i32.const 8
    i32.div_s
    local.tee 6
    i32.add
    local.tee 1
    i32.load8_u
    i32.const 7
    local.get 5
    local.get 6
    i32.const 3
    i32.shl
    i32.sub
    local.tee 5
    i32.sub
    i32.shr_u
    i32.const 1
    i32.and
    select
    i64.store
    local.get 2
    i32.const 1
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i64.const 4323521613979991040
        i64.const 4323455642275676160
        local.get 1
        local.get 4
        local.get 5
        i32.add
        local.tee 5
        i32.const 8
        i32.div_s
        local.tee 6
        i32.add
        local.tee 1
        i32.load8_u
        i32.const 7
        local.get 5
        local.get 6
        i32.const 3
        i32.shl
        i32.sub
        local.tee 5
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        select
        i64.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7606
  ;; Public source: swizzle_bit_to_grayscale(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5410
  (func $fn_7606 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 3
    local.get 0
    i32.const -1
    i32.const 0
    local.get 1
    local.get 5
    i32.const 8
    i32.div_s
    local.tee 6
    i32.add
    local.tee 1
    i32.load8_u
    i32.const 7
    local.get 5
    local.get 6
    i32.const 3
    i32.shl
    i32.sub
    local.tee 5
    i32.sub
    i32.shr_u
    i32.const 1
    i32.and
    select
    i32.store8
    local.get 2
    i32.const 1
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.add
        i32.const -1
        i32.const 0
        local.get 1
        local.get 4
        local.get 5
        i32.add
        local.tee 5
        i32.const 8
        i32.div_s
        local.tee 6
        i32.add
        local.tee 1
        i32.load8_u
        i32.const 7
        local.get 5
        local.get 6
        i32.const 3
        i32.shl
        i32.sub
        local.tee 5
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        select
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7607
  ;; Public source: swizzle_bit_to_565(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5408
  (func $fn_7607 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 3
    local.get 0
    i32.const -1
    i32.const 0
    local.get 1
    local.get 5
    i32.const 8
    i32.div_s
    local.tee 6
    i32.add
    local.tee 1
    i32.load8_u
    i32.const 7
    local.get 5
    local.get 6
    i32.const 3
    i32.shl
    i32.sub
    local.tee 5
    i32.sub
    i32.shr_u
    i32.const 1
    i32.and
    select
    i32.store16
    local.get 2
    i32.const 1
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.const -1
        i32.const 0
        local.get 1
        local.get 4
        local.get 5
        i32.add
        local.tee 5
        i32.const 8
        i32.div_s
        local.tee 6
        i32.add
        local.tee 1
        i32.load8_u
        i32.const 7
        local.get 5
        local.get 6
        i32.const 3
        i32.shl
        i32.sub
        local.tee 5
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        select
        i32.store16
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7608
  ;; Public source: swizzle_bit_to_n32(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5409
  (func $fn_7608 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 3
    local.get 0
    i32.const -1
    i32.const -16777216
    local.get 1
    local.get 5
    i32.const 8
    i32.div_s
    local.tee 6
    i32.add
    local.tee 1
    i32.load8_u
    i32.const 7
    local.get 5
    local.get 6
    i32.const 3
    i32.shl
    i32.sub
    local.tee 5
    i32.sub
    i32.shr_u
    i32.const 1
    i32.and
    select
    i32.store
    local.get 2
    i32.const 1
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const -1
        i32.const -16777216
        local.get 1
        local.get 4
        local.get 5
        i32.add
        local.tee 5
        i32.const 8
        i32.div_s
        local.tee 6
        i32.add
        local.tee 1
        i32.load8_u
        i32.const 7
        local.get 5
        local.get 6
        i32.const 3
        i32.shl
        i32.sub
        local.tee 5
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        select
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7609
  ;; Public source: void SkSwizzler::SkipLeadingGrayAlphaZerosThen<&swizzle_grayalpha_to_n32_unpremul(void*, unsigned char const*, int, int, int, int, unsigned int const*)>(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5399
  (func $fn_7609 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      local.get 4
      i32.const 2
      i32.div_s
      i32.const 1
      i32.shl
      local.set 6
      local.get 2
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.load16_u
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 3
          i32.const 1
          i32.add
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.const 4
            i32.add
            local.set 7
            local.get 1
            i32.const -2
            i32.and
            local.set 8
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 0
              local.get 6
              i32.const 2
              i32.shl
              local.tee 9
              i32.add
              local.get 5
              i32.load8_u offset=1
              i32.const 24
              i32.shl
              local.get 5
              i32.load8_u
              local.tee 2
              i32.const 8
              i32.shl
              i32.or
              local.get 2
              i32.const 16
              i32.shl
              i32.or
              local.get 2
              i32.or
              i32.store
              local.get 7
              local.get 9
              i32.add
              local.get 4
              local.get 5
              i32.add
              local.tee 2
              i32.load8_u offset=1
              i32.const 24
              i32.shl
              local.get 2
              i32.load8_u
              local.tee 5
              i32.const 8
              i32.shl
              i32.or
              local.get 5
              i32.const 16
              i32.shl
              i32.or
              local.get 5
              i32.or
              i32.store
              local.get 6
              i32.const 2
              i32.add
              local.set 6
              local.get 2
              local.get 4
              i32.add
              local.set 5
              local.get 3
              i32.const 2
              i32.add
              local.tee 3
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load8_u offset=1
          i32.const 24
          i32.shl
          local.get 5
          i32.load8_u
          local.tee 0
          i32.const 8
          i32.shl
          i32.or
          local.get 0
          i32.const 16
          i32.shl
          i32.or
          local.get 0
          i32.or
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.gt_s
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7610
  ;; Public source: swizzle_grayalpha_to_n32_unpremul(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5398
  (func $fn_7610 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          local.get 5
          i32.load8_u offset=1
          i32.const 24
          i32.shl
          local.get 5
          i32.load8_u
          local.tee 6
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.const 16
          i32.shl
          i32.or
          local.get 6
          i32.or
          i32.store
          local.get 7
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u offset=1
          i32.const 24
          i32.shl
          local.get 5
          i32.load8_u
          local.tee 6
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.const 16
          i32.shl
          i32.or
          local.get 6
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 4
          local.get 5
          i32.add
          local.set 5
          local.get 3
          i32.const 2
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u offset=1
      i32.const 24
      i32.shl
      local.get 5
      i32.load8_u
      local.tee 0
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 16
      i32.shl
      i32.or
      local.get 0
      i32.or
      i32.store
    end)
  ;; Function 7611
  ;; Initial table slot: 5397
  (func $fn_7611 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 2
        i32.div_s
        local.tee 5
        local.get 2
        i32.mul
        i32.const 1
        i32.shl
        local.get 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load16_u
          br_if 1 (;@2;)
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 3
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 1
    local.get 4
    local.get 2
    i32.const 909836
    i32.load
    call_indirect (type 4))
  ;; Function 7612
  ;; Public source: portable::gather_rf16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 346
  (func $fn_7612 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    v128.load16_splat
    v128.load16_lane 1
    v128.load16_lane 2
    v128.load16_lane 3
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7613
  ;; Initial table slot: 5396
  (func $fn_7613 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909836
    i32.load
    call_indirect (type 4))
  ;; Function 7614
  ;; Initial table slot: 5395
  (func $fn_7614 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=3
        local.tee 3
        local.get 5
        i32.load8_u offset=1
        i32.mul
        i32.const 128
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.get 6
        i32.add
        i32.const 5
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 3
        local.get 5
        i32.load8_u
        i32.mul
        i32.const 128
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.get 6
        i32.add
        i32.const 63488
        i32.and
        i32.or
        local.get 5
        i32.load8_u offset=2
        local.get 3
        i32.mul
        i32.const 128
        i32.add
        local.tee 3
        i32.const 8
        i32.shr_u
        local.get 3
        i32.add
        i32.const 11
        i32.shr_u
        i32.or
        i32.store16
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7615
  ;; Initial table slot: 5394
  (func $fn_7615 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909848
    i32.load
    call_indirect (type 4))
  ;; Function 7616
  ;; Initial table slot: 5393
  (func $fn_7616 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=3
        local.tee 3
        local.get 5
        i32.load8_u
        i32.mul
        i32.const 257
        i32.mul
        i32.const 32896
        i32.add
        i32.const 16711680
        i32.and
        local.get 5
        i32.load8_u offset=1
        local.get 3
        i32.mul
        i32.const 128
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.get 6
        i32.add
        i32.const 261888
        i32.and
        i32.or
        local.get 5
        i32.load8_u offset=2
        local.get 3
        i32.mul
        i32.const 128
        i32.add
        local.tee 3
        i32.const 8
        i32.shr_u
        local.get 3
        i32.add
        i32.const 8
        i32.shr_u
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7617
  ;; Initial table slot: 5392
  (func $fn_7617 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909844
    i32.load
    call_indirect (type 4))
  ;; Function 7618
  ;; Initial table slot: 5391
  (func $fn_7618 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=3
        local.tee 3
        local.get 5
        i32.load8_u
        i32.mul
        i32.const 128
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.get 6
        i32.add
        i32.const 8
        i32.shr_u
        local.get 3
        local.get 5
        i32.load8_u offset=2
        i32.mul
        i32.const 257
        i32.mul
        i32.const 32896
        i32.add
        i32.const 16711680
        i32.and
        i32.or
        local.get 5
        i32.load8_u offset=1
        local.get 3
        i32.mul
        i32.const 128
        i32.add
        local.tee 3
        i32.const 8
        i32.shr_u
        local.get 3
        i32.add
        i32.const 261888
        i32.and
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7619
  ;; Public source: void SkSwizzler::SkipLeading8888ZerosThen<&sample4(void*, unsigned char const*, int, int, int, int, unsigned int const*)>(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5390
  (func $fn_7619 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.div_s
      i32.const 2
      i32.shl
      local.set 6
      local.get 2
      local.set 1
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load
            if  ;; label = @5
              local.get 1
              i32.const 3
              i32.and
              local.set 6
              i32.const 0
              local.set 7
              local.get 3
              local.get 2
              i32.sub
              i32.const -4
              i32.le_u
              br_if 1 (;@4;)
              i32.const 0
              local.set 1
              br 3 (;@2;)
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 1
            i32.const 1
            i32.gt_s
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 0
        i32.const 12
        i32.add
        local.set 8
        local.get 0
        i32.const 8
        i32.add
        local.set 9
        local.get 0
        i32.const 4
        i32.add
        local.set 10
        local.get 1
        i32.const -4
        i32.and
        local.set 11
        i32.const 0
        local.set 1
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.get 5
          i32.load
          i32.store
          local.get 2
          local.get 10
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load
          i32.store
          local.get 2
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load
          i32.store
          local.get 2
          local.get 8
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 2
          i32.load
          i32.store
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 2
          local.get 4
          i32.add
          local.set 5
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load
        i32.store
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7620
  ;; Public source: void SkSwizzler::SkipLeading8888ZerosThen<&copy(void*, unsigned char const*, int, int, int, int, unsigned int const*)>(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5388
  (func $fn_7620 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 4
        i32.div_s
        local.tee 5
        local.get 2
        i32.mul
        i32.const 2
        i32.shl
        local.get 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 6
          i32.load
          br_if 1 (;@2;)
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.set 6
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 6
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 2
    local.get 3
    i32.mul
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 4
      local.get 0
      memory.copy
    end)
  ;; Function 7621
  ;; Initial table slot: 5387
  (func $fn_7621 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=1
        i32.const 3
        i32.shl
        i32.const 2016
        i32.and
        local.get 5
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        i32.or
        local.get 5
        i32.load8_u
        i32.const 3
        i32.shr_u
        i32.or
        i32.store16
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7622
  ;; Public source: void SkSwizzler::SkipLeading8888ZerosThen<&swizzle_rgba_to_bgra_unpremul(void*, unsigned char const*, int, int, int, int, unsigned int const*)>(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5386
  (func $fn_7622 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 6
      local.get 4
      i32.const 4
      i32.div_s
      i32.const 2
      i32.shl
      local.set 3
      local.get 2
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.load
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.const 0
          local.set 3
          local.get 6
          i32.const 1
          i32.add
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.const 4
            i32.add
            local.set 6
            local.get 1
            i32.const -2
            i32.and
            local.set 8
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              local.get 3
              i32.const 2
              i32.shl
              local.tee 2
              i32.add
              local.get 5
              i32.load8_u offset=2
              local.get 5
              i32.load8_u
              i32.const 16
              i32.shl
              local.get 5
              i32.load8_u offset=3
              i32.const 24
              i32.shl
              i32.or
              local.get 5
              i32.load8_u offset=1
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.store
              local.get 2
              local.get 6
              i32.add
              local.get 4
              local.get 5
              i32.add
              local.tee 2
              i32.load8_u
              i32.const 16
              i32.shl
              local.get 2
              i32.load8_u offset=3
              i32.const 24
              i32.shl
              i32.or
              local.get 2
              i32.load8_u offset=1
              i32.const 8
              i32.shl
              i32.or
              local.get 2
              i32.load8_u offset=2
              i32.or
              i32.store
              local.get 3
              i32.const 2
              i32.add
              local.set 3
              local.get 2
              local.get 4
              i32.add
              local.set 5
              local.get 1
              i32.const 2
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load8_u offset=2
          local.get 5
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=3
          i32.const 24
          i32.shl
          i32.or
          local.get 5
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.store
          br 2 (;@1;)
        end
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 3
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.gt_s
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7623
  ;; Public source: portable::store_rf16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 345
  (func $fn_7623 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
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
    f32x4.abs
    local.tee 13
    i32.const 13
    i32x4.shr_u
    local.get 4
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 13
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    local.get 4
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.store64_lane align=2 0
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
  ;; Function 7624
  ;; Public source: swizzle_rgba_to_bgra_unpremul(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5385
  (func $fn_7624 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load8_u offset=2
          local.get 5
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=3
          i32.const 24
          i32.shl
          i32.or
          local.get 5
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 3
          i32.load8_u offset=3
          i32.const 24
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=2
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u offset=2
      local.get 5
      i32.load8_u
      i32.const 16
      i32.shl
      local.get 5
      i32.load8_u offset=3
      i32.const 24
      i32.shl
      i32.or
      local.get 5
      i32.load8_u offset=1
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.store
    end)
  ;; Function 7625
  ;; Initial table slot: 5384
  (func $fn_7625 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 4
        i32.div_s
        local.tee 5
        local.get 2
        i32.mul
        i32.const 2
        i32.shl
        local.get 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          br_if 1 (;@2;)
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 1
    local.get 4
    local.get 2
    i32.const 909812
    i32.load
    call_indirect (type 4))
  ;; Function 7626
  ;; Initial table slot: 5383
  (func $fn_7626 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909812
    i32.load
    call_indirect (type 4))
  ;; Function 7627
  ;; Initial table slot: 5382
  (func $fn_7627 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      local.get 4
      i32.const 4
      i32.div_s
      i32.const 2
      i32.shl
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.load
        if  ;; label = @3
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            i32.load8_u offset=2
            local.set 6
            local.get 5
            i32.load8_u offset=1
            local.set 7
            local.get 5
            i32.load8_u
            local.set 8
            local.get 0
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.load8_u offset=3
            local.tee 1
            i32.const 255
            i32.eq
            if (result i32)  ;; label = @5
              local.get 8
              i32.const 16
              i32.shl
              local.get 7
              i32.const 8
              i32.shl
              i32.or
              local.get 6
              i32.or
              i32.const -16777216
              i32.or
            else
              local.get 1
              local.get 7
              i32.mul
              i32.const 128
              i32.add
              local.tee 7
              i32.const 8
              i32.shr_u
              local.get 7
              i32.add
              i32.const 261888
              i32.and
              local.get 1
              local.get 8
              i32.mul
              i32.const 257
              i32.mul
              i32.const 32896
              i32.add
              i32.const 33488896
              i32.and
              local.get 1
              i32.const 24
              i32.shl
              i32.or
              i32.or
              local.get 1
              local.get 6
              i32.mul
              i32.const 128
              i32.add
              local.tee 1
              i32.const 8
              i32.shr_u
              local.get 1
              i32.add
              i32.const 8
              i32.shr_u
              i32.or
            end
            i32.store
            local.get 4
            local.get 5
            i32.add
            local.set 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        local.get 5
        i32.add
        local.set 5
        local.get 2
        i32.const 1
        i32.gt_s
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7628
  ;; Initial table slot: 5381
  (func $fn_7628 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 5
        i32.load8_u offset=2
        local.set 6
        local.get 5
        i32.load8_u offset=1
        local.set 7
        local.get 5
        i32.load8_u
        local.set 8
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=3
        local.tee 1
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 16
          i32.shl
          local.get 7
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 1
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 7
          i32.const 8
          i32.shr_u
          local.get 7
          i32.add
          i32.const 261888
          i32.and
          local.get 1
          local.get 8
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 1
          i32.const 24
          i32.shl
          i32.or
          i32.or
          local.get 1
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 1
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
        end
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7629
  ;; Initial table slot: 5380
  (func $fn_7629 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 4
        i32.div_s
        local.tee 5
        local.get 2
        i32.mul
        i32.const 2
        i32.shl
        local.get 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          br_if 1 (;@2;)
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 1
    local.get 4
    local.get 2
    i32.const 909820
    i32.load
    call_indirect (type 4))
  ;; Function 7630
  ;; Initial table slot: 5379
  (func $fn_7630 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909820
    i32.load
    call_indirect (type 4))
  ;; Function 7631
  ;; Public source: swizzle_rgba16_to_bgra_unpremul(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5378
  (func $fn_7631 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load8_u offset=4
          local.get 5
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=6
          i32.const 24
          i32.shl
          i32.or
          local.get 5
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 3
          i32.load8_u offset=6
          i32.const 24
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=4
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u offset=4
      local.get 5
      i32.load8_u
      i32.const 16
      i32.shl
      local.get 5
      i32.load8_u offset=6
      i32.const 24
      i32.shl
      i32.or
      local.get 5
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.store
    end)
  ;; Function 7632
  ;; Initial table slot: 5377
  (func $fn_7632 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 5
        i32.load8_u offset=4
        local.set 6
        local.get 5
        i32.load8_u offset=2
        local.set 7
        local.get 5
        i32.load8_u
        local.set 8
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=6
        local.tee 1
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 16
          i32.shl
          local.get 7
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 1
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 7
          i32.const 8
          i32.shr_u
          local.get 7
          i32.add
          i32.const 261888
          i32.and
          local.get 1
          local.get 8
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 1
          i32.const 24
          i32.shl
          i32.or
          i32.or
          local.get 1
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 1
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
        end
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7633
  ;; Initial table slot: 5376
  (func $fn_7633 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      local.get 4
      i32.const 4
      i32.div_s
      i32.const 2
      i32.shl
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.load
        if  ;; label = @3
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            i32.load8_u offset=2
            local.set 6
            local.get 5
            i32.load8_u offset=1
            local.set 7
            local.get 5
            i32.load8_u
            local.set 8
            local.get 0
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.load8_u offset=3
            local.tee 1
            i32.const 255
            i32.eq
            if (result i32)  ;; label = @5
              local.get 7
              i32.const 8
              i32.shl
              local.get 6
              i32.const 16
              i32.shl
              i32.or
              local.get 8
              i32.or
              i32.const -16777216
              i32.or
            else
              local.get 1
              local.get 7
              i32.mul
              i32.const 128
              i32.add
              local.tee 7
              i32.const 8
              i32.shr_u
              local.get 7
              i32.add
              i32.const 261888
              i32.and
              local.get 1
              local.get 6
              i32.mul
              i32.const 257
              i32.mul
              i32.const 32896
              i32.add
              i32.const 33488896
              i32.and
              local.get 1
              i32.const 24
              i32.shl
              local.get 1
              local.get 8
              i32.mul
              i32.const 128
              i32.add
              local.tee 1
              i32.const 8
              i32.shr_u
              local.get 1
              i32.add
              i32.const 8
              i32.shr_u
              i32.or
              i32.or
              i32.or
            end
            i32.store
            local.get 4
            local.get 5
            i32.add
            local.set 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        local.get 5
        i32.add
        local.set 5
        local.get 2
        i32.const 1
        i32.gt_s
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7634
  ;; Public source: portable::load_rf16_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 344
  (func $fn_7634 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load64_zero align=1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7635
  ;; Initial table slot: 5375
  (func $fn_7635 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 5
        i32.load8_u offset=2
        local.set 6
        local.get 5
        i32.load8_u offset=1
        local.set 7
        local.get 5
        i32.load8_u
        local.set 8
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=3
        local.tee 1
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 8
          i32.shl
          local.get 6
          i32.const 16
          i32.shl
          i32.or
          local.get 8
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 1
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 7
          i32.const 8
          i32.shr_u
          local.get 7
          i32.add
          i32.const 261888
          i32.and
          local.get 1
          local.get 6
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 1
          i32.const 24
          i32.shl
          local.get 1
          local.get 8
          i32.mul
          i32.const 128
          i32.add
          local.tee 1
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
          i32.or
          i32.or
        end
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7636
  ;; Initial table slot: 5374
  (func $fn_7636 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 4
        i32.div_s
        local.tee 5
        local.get 2
        i32.mul
        i32.const 2
        i32.shl
        local.get 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          br_if 1 (;@2;)
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 1
    local.get 4
    local.get 2
    i32.const 909816
    i32.load
    call_indirect (type 4))
  ;; Function 7637
  ;; Initial table slot: 5373
  (func $fn_7637 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909816
    i32.load
    call_indirect (type 4))
  ;; Function 7638
  ;; Public source: swizzle_rgba16_to_rgba_unpremul(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5372
  (func $fn_7638 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load8_u
          local.get 5
          i32.load8_u offset=4
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=6
          i32.const 24
          i32.shl
          i32.or
          local.get 5
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load8_u offset=4
          i32.const 16
          i32.shl
          local.get 3
          i32.load8_u offset=6
          i32.const 24
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.load8_u
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u
      local.get 5
      i32.load8_u offset=4
      i32.const 16
      i32.shl
      local.get 5
      i32.load8_u offset=6
      i32.const 24
      i32.shl
      i32.or
      local.get 5
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.store
    end)
  ;; Function 7639
  ;; Initial table slot: 5371
  (func $fn_7639 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 5
        i32.load8_u offset=4
        local.set 6
        local.get 5
        i32.load8_u offset=2
        local.set 7
        local.get 5
        i32.load8_u
        local.set 8
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=6
        local.tee 1
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 8
          i32.shl
          local.get 6
          i32.const 16
          i32.shl
          i32.or
          local.get 8
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 1
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 7
          i32.const 8
          i32.shr_u
          local.get 7
          i32.add
          i32.const 261888
          i32.and
          local.get 1
          local.get 6
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 1
          i32.const 24
          i32.shl
          local.get 1
          local.get 8
          i32.mul
          i32.const 128
          i32.add
          local.tee 1
          i32.const 8
          i32.shr_u
          local.get 1
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
          i32.or
          i32.or
        end
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7640
  ;; Initial table slot: 5370
  (func $fn_7640 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=1
        i32.const 3
        i32.shl
        i32.const 2016
        i32.and
        local.get 5
        i32.load8_u
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        i32.or
        local.get 5
        i32.load8_u offset=2
        i32.const 3
        i32.shr_u
        i32.or
        i32.store16
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7641
  ;; Initial table slot: 5369
  (func $fn_7641 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=2
        i32.const 3
        i32.shl
        i32.const 2016
        i32.and
        local.get 5
        i32.load8_u
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        i32.or
        local.get 5
        i32.load8_u offset=4
        i32.const 3
        i32.shr_u
        i32.or
        i32.store16
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7642
  ;; Initial table slot: 5368
  (func $fn_7642 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909828
    i32.load
    call_indirect (type 4))
  ;; Function 7643
  ;; Public source: swizzle_rgb_to_bgra(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5367
  (func $fn_7643 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load8_u offset=2
          local.get 5
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 3
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=2
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u offset=2
      local.get 5
      i32.load8_u
      i32.const 16
      i32.shl
      local.get 5
      i32.load8_u offset=1
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.const -16777216
      i32.or
      i32.store
    end)
  ;; Function 7644
  ;; Public source: swizzle_rgb16_to_bgra(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5366
  (func $fn_7644 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load8_u offset=4
          local.get 5
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load8_u
          i32.const 16
          i32.shl
          local.get 3
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=4
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u offset=4
      local.get 5
      i32.load8_u
      i32.const 16
      i32.shl
      local.get 5
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.const -16777216
      i32.or
      i32.store
    end)
  ;; Function 7645
  ;; Public source: portable::load_rf16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 343
  (func $fn_7645 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load64_zero align=1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7646
  ;; Initial table slot: 5365
  (func $fn_7646 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909824
    i32.load
    call_indirect (type 4))
  ;; Function 7647
  ;; Public source: swizzle_rgb_to_rgba(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5364
  (func $fn_7647 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load16_u align=1
          local.get 5
          i32.load8_u offset=2
          i32.const 16
          i32.shl
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load16_u align=1
          local.get 3
          i32.load8_u offset=2
          i32.const 16
          i32.shl
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load16_u align=1
      local.get 5
      i32.load8_u offset=2
      i32.const 16
      i32.shl
      i32.or
      i32.const -16777216
      i32.or
      i32.store
    end)
  ;; Function 7648
  ;; Public source: swizzle_rgb16_to_rgba(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5363
  (func $fn_7648 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 5
          i32.load8_u
          local.get 5
          i32.load8_u offset=4
          i32.const 16
          i32.shl
          local.get 5
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 3
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load8_u offset=4
          i32.const 16
          i32.shl
          local.get 3
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.load8_u
          i32.or
          i32.const -16777216
          i32.or
          i32.store
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 3
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load8_u
      local.get 5
      i32.load8_u offset=4
      i32.const 16
      i32.shl
      local.get 5
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      i32.or
      i32.or
      i32.const -16777216
      i32.or
      i32.store
    end)
  ;; Function 7649
  ;; Initial table slot: 5362
  (func $fn_7649 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        local.get 5
        i32.load8_u
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        local.get 3
        i32.const 5
        i32.shr_u
        i32.const 2016
        i32.and
        i32.or
        local.get 3
        i32.const 19
        i32.shr_u
        i32.const 31
        i32.and
        i32.or
        i32.store16
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7650
  ;; Public source: swizzle_index_to_n32_skipZ(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5361
  (func $fn_7650 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      local.get 1
      local.get 5
      i32.add
      local.set 1
      i32.const 0
      local.set 5
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 8
        local.get 2
        i32.const 2147483646
        i32.and
        local.set 9
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 7
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 7
            i32.store
          end
          local.get 6
          local.get 1
          local.get 4
          i32.add
          local.tee 1
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 7
          if  ;; label = @4
            local.get 8
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 7
            i32.store
          end
          local.get 5
          i32.const 2
          i32.add
          local.set 5
          local.get 1
          local.get 4
          i32.add
          local.set 1
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 1
      i32.load8_u
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      local.get 1
      i32.store
    end)
  ;; Function 7651
  ;; Public source: swizzle_index_to_n32(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5360
  (func $fn_7651 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 12
        i32.add
        local.set 9
        local.get 0
        i32.const 8
        i32.add
        local.set 10
        local.get 0
        i32.const 4
        i32.add
        local.set 11
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 12
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.get 6
          local.get 5
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 1
          local.get 11
          i32.add
          local.get 6
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 1
          local.get 10
          i32.add
          local.get 6
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 1
          local.get 9
          i32.add
          local.get 6
          local.get 4
          local.get 5
          i32.add
          local.tee 1
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 1
          local.get 4
          i32.add
          local.set 5
          local.get 8
          i32.const 4
          i32.add
          local.tee 8
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        local.get 5
        i32.load8_u
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7652
  ;; Initial table slot: 5359
  (func $fn_7652 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    local.get 6
    i32.const -1
    local.get 3
    i32.shl
    i32.const -1
    i32.xor
    i32.const 255
    i32.and
    local.tee 8
    local.get 1
    local.get 5
    i32.const 8
    i32.div_s
    local.tee 7
    i32.add
    local.tee 1
    i32.load8_u
    i32.const 8
    local.get 3
    i32.sub
    local.tee 9
    local.get 5
    local.get 7
    i32.const 3
    i32.shl
    i32.sub
    local.tee 5
    i32.sub
    i32.shr_u
    i32.and
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 3
    i32.const 8
    i32.shl
    i32.const 63488
    i32.and
    local.get 3
    i32.const 5
    i32.shr_u
    i32.const 2016
    i32.and
    i32.or
    local.get 3
    i32.const 19
    i32.shr_u
    i32.const 31
    i32.and
    i32.or
    i32.store16
    i32.const 1
    local.set 3
    local.get 2
    i32.const 1
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        local.get 1
        local.get 4
        local.get 5
        i32.add
        local.tee 5
        i32.const 8
        i32.div_s
        local.tee 7
        i32.add
        local.tee 1
        i32.load8_u
        local.get 9
        local.get 5
        local.get 7
        i32.const 3
        i32.shl
        i32.sub
        local.tee 5
        i32.sub
        i32.shr_u
        local.get 8
        i32.and
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 7
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        local.get 7
        i32.const 5
        i32.shr_u
        i32.const 2016
        i32.and
        i32.or
        local.get 7
        i32.const 19
        i32.shr_u
        i32.const 31
        i32.and
        i32.or
        i32.store16
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7653
  ;; Public source: swizzle_small_index_to_n32(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5358
  (func $fn_7653 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    local.get 6
    i32.const -1
    local.get 3
    i32.shl
    i32.const -1
    i32.xor
    i32.const 255
    i32.and
    local.tee 8
    local.get 1
    local.get 5
    i32.const 8
    i32.div_s
    local.tee 7
    i32.add
    local.tee 1
    i32.load8_u
    i32.const 8
    local.get 3
    i32.sub
    local.tee 9
    local.get 5
    local.get 7
    i32.const 3
    i32.shl
    i32.sub
    local.tee 5
    i32.sub
    i32.shr_u
    i32.and
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.store
    i32.const 1
    local.set 3
    local.get 2
    i32.const 1
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        local.get 1
        local.get 4
        local.get 5
        i32.add
        local.tee 5
        i32.const 8
        i32.div_s
        local.tee 7
        i32.add
        local.tee 1
        i32.load8_u
        local.get 9
        local.get 5
        local.get 7
        i32.const 3
        i32.shl
        i32.sub
        local.tee 5
        i32.sub
        i32.shr_u
        local.get 8
        i32.and
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7654
  ;; Public source: void SkSwizzler::SkipLeadingGrayAlphaZerosThen<&swizzle_grayalpha_to_n32_premul(void*, unsigned char const*, int, int, int, int, unsigned int const*)>(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5357
  (func $fn_7654 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.add
      local.set 5
      local.get 4
      i32.const 2
      i32.div_s
      i32.const 1
      i32.shl
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.load16_u
        if  ;; label = @3
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.load8_u offset=1
            local.tee 3
            local.get 5
            i32.load8_u
            i32.mul
            i32.const 128
            i32.add
            local.tee 6
            i32.const 8
            i32.shr_u
            local.get 6
            i32.add
            local.tee 6
            i32.const 261888
            i32.and
            local.get 3
            i32.const 24
            i32.shl
            i32.or
            local.get 6
            i32.const 8
            i32.shr_u
            local.tee 3
            i32.const 16
            i32.shl
            i32.or
            local.get 3
            i32.or
            i32.store
            local.get 4
            local.get 5
            i32.add
            local.set 5
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        local.get 5
        i32.add
        local.set 5
        local.get 2
        i32.const 1
        i32.gt_s
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7655
  ;; Public source: swizzle_grayalpha_to_n32_premul(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5356
  (func $fn_7655 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load8_u offset=1
        local.tee 3
        local.get 5
        i32.load8_u
        i32.mul
        i32.const 128
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.get 6
        i32.add
        local.tee 6
        i32.const 8
        i32.shr_u
        local.tee 7
        i32.const 16
        i32.shl
        local.get 6
        i32.const 261888
        i32.and
        local.get 3
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.get 7
        i32.or
        i32.store
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7656
  ;; Public source: portable::gather_af16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 342
  (func $fn_7656 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    v128.load16_splat
    v128.load16_lane 1
    v128.load16_lane 2
    v128.load16_lane 3
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7657
  ;; Initial table slot: 5355
  (func $fn_7657 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 5
    i32.add
    local.tee 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 2
        i32.div_s
        local.tee 5
        local.get 2
        i32.mul
        i32.const 1
        i32.shl
        local.get 1
        i32.add
        local.set 4
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load16_u
          br_if 1 (;@2;)
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 3
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 1
    local.get 4
    local.get 2
    i32.const 909840
    i32.load
    call_indirect (type 4))
  ;; Function 7658
  ;; Initial table slot: 5354
  (func $fn_7658 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 5
    i32.add
    local.get 2
    i32.const 909840
    i32.load
    call_indirect (type 4))
  ;; Function 7659
  ;; Public source: swizzle_grayalpha_to_a8(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5353
  (func $fn_7659 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 3
        i32.add
        local.set 7
        local.get 0
        i32.const 2
        i32.add
        local.set 8
        local.get 0
        i32.const 1
        i32.add
        local.set 9
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 10
        i32.const 0
        local.set 2
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 5
          i32.load8_u offset=1
          i32.store8
          local.get 2
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u offset=1
          i32.store8
          local.get 2
          local.get 8
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u offset=1
          i32.store8
          local.get 2
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u offset=1
          i32.store8
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 4
          local.get 5
          i32.add
          local.set 5
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 5
        i32.load8_u offset=1
        i32.store8
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7660
  ;; Public source: sample8(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5407
  (func $fn_7660 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 24
        i32.add
        local.set 8
        local.get 0
        i32.const 16
        i32.add
        local.set 9
        local.get 0
        i32.const 8
        i32.add
        local.set 10
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 11
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          local.tee 1
          i32.add
          local.get 5
          i64.load
          i64.store
          local.get 1
          local.get 10
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i64.load
          i64.store
          local.get 1
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i64.load
          i64.store
          local.get 1
          local.get 8
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 1
          i64.load
          i64.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 1
          local.get 4
          i32.add
          local.set 5
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.get 5
        i64.load
        i64.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7661
  ;; Public source: sample6(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5406
  (func $fn_7661 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      local.get 2
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 6
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.load align=1
          i32.store align=1
          local.get 0
          local.get 5
          i32.load16_u offset=4 align=1
          i32.store16 offset=4 align=1
          local.get 0
          local.get 4
          local.get 5
          i32.add
          local.tee 1
          i32.load16_u offset=4 align=1
          i32.store16 offset=10 align=1
          local.get 0
          local.get 1
          i32.load align=1
          i32.store offset=6 align=1
          local.get 0
          local.get 1
          local.get 4
          i32.add
          local.tee 1
          i32.load16_u offset=4 align=1
          i32.store16 offset=16 align=1
          local.get 0
          local.get 1
          i32.load align=1
          i32.store offset=12 align=1
          local.get 0
          local.get 1
          local.get 4
          i32.add
          local.tee 1
          i32.load align=1
          i32.store offset=18 align=1
          local.get 0
          local.get 1
          i32.load16_u offset=4 align=1
          i32.store16 offset=22 align=1
          local.get 0
          i32.const 24
          i32.add
          local.set 0
          local.get 1
          local.get 4
          i32.add
          local.set 5
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.load align=1
        i32.store align=1
        local.get 0
        local.get 5
        i32.load16_u offset=4 align=1
        i32.store16 offset=4 align=1
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 0
        i32.const 6
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7662
  ;; Public source: sample4(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5389
  (func $fn_7662 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 12
        i32.add
        local.set 8
        local.get 0
        i32.const 8
        i32.add
        local.set 9
        local.get 0
        i32.const 4
        i32.add
        local.set 10
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 11
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.get 5
          i32.load
          i32.store
          local.get 1
          local.get 10
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load
          i32.store
          local.get 1
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load
          i32.store
          local.get 1
          local.get 8
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 1
          i32.load
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 1
          local.get 4
          i32.add
          local.set 5
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.load
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7663
  ;; Public source: sample2(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5405
  (func $fn_7663 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 6
        i32.add
        local.set 8
        local.get 0
        i32.const 4
        i32.add
        local.set 9
        local.get 0
        i32.const 2
        i32.add
        local.set 10
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 11
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          local.tee 1
          i32.add
          local.get 5
          i32.load16_u
          i32.store16
          local.get 1
          local.get 10
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load16_u
          i32.store16
          local.get 1
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load16_u
          i32.store16
          local.get 1
          local.get 8
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 1
          i32.load16_u
          i32.store16
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 1
          local.get 4
          i32.add
          local.set 5
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load16_u
        i32.store16
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7664
  ;; Public source: sample1(void*, unsigned char const*, int, int, int, int, unsigned int const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5404
  (func $fn_7664 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.and
      local.set 3
      local.get 1
      local.get 5
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 3
        i32.add
        local.set 7
        local.get 0
        i32.const 2
        i32.add
        local.set 8
        local.get 0
        i32.const 1
        i32.add
        local.set 9
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 10
        i32.const 0
        local.set 2
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 5
          i32.load8_u
          i32.store8
          local.get 2
          local.get 9
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u
          i32.store8
          local.get 2
          local.get 8
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u
          i32.store8
          local.get 2
          local.get 7
          i32.add
          local.get 4
          local.get 5
          i32.add
          local.tee 5
          i32.load8_u
          i32.store8
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 4
          local.get 5
          i32.add
          local.set 5
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 5
        i32.load8_u
        i32.store8
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7665
  ;; Initial table slot: 5352
  (func $fn_7665 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 3
    i32.mul
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 5
      i32.add
      local.get 2
      memory.copy
    end)
  ;; Function 7666
  ;; Public source: portable::store_af16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 341
  (func $fn_7666 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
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
    local.get 7
    f32x4.abs
    local.tee 13
    i32.const 13
    i32x4.shr_u
    local.get 7
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 13
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    local.get 7
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.store64_lane align=2 0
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
  ;; Function 7667
  ;; Initial table slot: 5351
  (func $fn_7667 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 1828056
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 7668
  ;; Initial table slot: 5350
  (func $fn_7668 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 1828056
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 7669
  ;; Public source: png_push_fill_buffer | third_party/externals/libpng/pngpread.c | match: exact
  ;; Initial table slot: 5349
  (func $fn_7669 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=632
      local.tee 3
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 2
        local.get 3
        i32.lt_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=608
          local.get 3
          memory.copy
        end
        local.get 0
        local.get 0
        i32.load offset=640
        local.get 3
        i32.sub
        i32.store offset=640
        local.get 0
        local.get 0
        i32.load offset=632
        local.get 3
        i32.sub
        i32.store offset=632
        local.get 0
        local.get 0
        i32.load offset=608
        local.get 3
        i32.add
        i32.store offset=608
        local.get 2
        local.get 3
        i32.sub
        local.set 2
        local.get 1
        local.get 3
        i32.add
        local.set 1
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=644
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      local.get 2
      local.get 3
      i32.lt_u
      select
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=616
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=640
      local.get 2
      i32.sub
      i32.store offset=640
      local.get 0
      local.get 0
      i32.load offset=644
      local.get 2
      i32.sub
      i32.store offset=644
      local.get 0
      local.get 0
      i32.load offset=616
      local.get 2
      i32.add
      i32.store offset=616
    end)
  ;; Function 7670
  ;; Initial table slot: 5452
  (func $fn_7670 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.store offset=644
      local.get 0
      local.get 2
      i32.store offset=620
      local.get 0
      local.get 2
      i32.store offset=616
      local.get 0
      local.get 0
      i32.load offset=632
      local.get 3
      i32.add
      local.tee 2
      i32.store offset=640
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=648
                  br_table 3 (;@4;) 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=208
                    local.tee 2
                    i32.const 256
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=640
                      i32.const 7
                      i32.le_u
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 0
                      call $fn_2070
                      i32.store offset=624
                      local.get 0
                      local.get 0
                      i32.load offset=208
                      i32.const 256
                      i32.or
                      local.tee 2
                      i32.store offset=208
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              block (result i32)  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load offset=380
                                    local.tee 3
                                    i32.const 1229209940
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 2
                                        i32.const 8192
                                        i32.or
                                        local.tee 2
                                        i32.store offset=208
                                      end
                                      local.get 2
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 2
                                      i32.const 2
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=431
                                        i32.const 3
                                        i32.eq
                                        br_if 8 (;@10;)
                                      end
                                      local.get 0
                                      i32.const 2
                                      i32.store offset=648
                                      local.get 2
                                      i32.const 8196
                                      i32.and
                                      i32.const 4
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load offset=624
                                        i32.eqz
                                        br_if 11 (;@7;)
                                      end
                                      local.get 0
                                      local.get 2
                                      i32.const 4
                                      i32.or
                                      i32.store offset=208
                                      local.get 2
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 64132
                                        call $fn_1377
                                      end
                                      local.get 0
                                      i32.const 1229209940
                                      call $fn_1543
                                      local.tee 2
                                      br_if 1 (;@16;)
                                      local.get 0
                                      i32.const 2
                                      i32.store offset=648
                                      local.get 0
                                      local.get 0
                                      i32.load offset=624
                                      i32.store offset=404
                                      local.get 0
                                      i32.load offset=596
                                      local.tee 2
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 1
                                        local.get 2
                                        call_indirect (type 2)
                                      end
                                      local.get 0
                                      i32.load offset=372
                                      local.set 2
                                      local.get 0
                                      i32.load8_u offset=434
                                      local.tee 3
                                      i32.const 8
                                      i32.lt_u
                                      br_if 2 (;@15;)
                                      local.get 2
                                      local.get 3
                                      i32.const 3
                                      i32.shr_u
                                      i32.mul
                                      br 3 (;@14;)
                                    end
                                    local.get 2
                                    i32.const 4
                                    i32.and
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 2
                                      i32.const 8200
                                      i32.or
                                      i32.store offset=208
                                    end
                                    block  ;; label = @17
                                      local.get 3
                                      i32.const 1229278788
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 1229472850
                                        i32.ne
                                        br_if 1 (;@17;)
                                        local.get 0
                                        i32.load offset=624
                                        i32.const 13
                                        i32.ne
                                        br_if 9 (;@9;)
                                        local.get 0
                                        i32.load offset=640
                                        i32.const 16
                                        i32.le_u
                                        br_if 10 (;@8;)
                                        local.get 0
                                        local.get 1
                                        i32.const 13
                                        call $fn_1044
                                        br 6 (;@12;)
                                      end
                                      local.get 0
                                      i32.load offset=640
                                      local.get 0
                                      i32.load offset=624
                                      local.tee 2
                                      i32.const 4
                                      i32.add
                                      i32.lt_u
                                      br_if 9 (;@8;)
                                      local.get 0
                                      local.get 1
                                      local.get 2
                                      call $fn_1044
                                      local.get 0
                                      i32.const 6
                                      i32.store offset=648
                                      local.get 0
                                      i32.load offset=604
                                      local.tee 2
                                      i32.eqz
                                      br_if 5 (;@12;)
                                      local.get 0
                                      local.get 1
                                      local.get 2
                                      call_indirect (type 2)
                                      br 5 (;@12;)
                                    end
                                    local.get 0
                                    local.get 3
                                    call $fn_1543
                                    local.tee 2
                                    i32.eqz
                                    br_if 3 (;@13;)
                                  end
                                  local.get 0
                                  i32.load offset=640
                                  local.get 0
                                  i32.load offset=624
                                  local.tee 4
                                  i32.const 4
                                  i32.add
                                  i32.lt_u
                                  br_if 7 (;@8;)
                                  local.get 0
                                  local.get 1
                                  local.get 4
                                  local.get 2
                                  call $fn_1778
                                  drop
                                  local.get 3
                                  i32.const 1347179589
                                  i32.ne
                                  br_if 3 (;@12;)
                                  local.get 0
                                  local.get 0
                                  i32.load offset=208
                                  i32.const 2
                                  i32.or
                                  i32.store offset=208
                                  br 3 (;@12;)
                                end
                                local.get 2
                                local.get 3
                                i32.mul
                                i32.const 7
                                i32.add
                                i32.const 3
                                i32.shr_u
                              end
                              i32.const 1
                              i32.add
                              i32.store offset=240
                              local.get 0
                              local.get 0
                              i32.load offset=388
                              i32.store offset=236
                              br 6 (;@7;)
                            end
                            local.get 0
                            i32.load offset=640
                            local.get 0
                            i32.load offset=624
                            local.tee 2
                            i32.const 4
                            i32.add
                            i32.lt_u
                            br_if 4 (;@8;)
                            local.get 0
                            local.get 1
                            local.get 2
                            call $fn_1044
                          end
                          local.get 0
                          local.get 0
                          i32.load offset=208
                          i32.const -257
                          i32.and
                          i32.store offset=208
                          br 4 (;@7;)
                        end
                        local.get 0
                        i32.const 71899
                        call $fn_284
                        unreachable
                      end
                      local.get 0
                      i32.const 71924
                      call $fn_284
                      unreachable
                    end
                    local.get 0
                    i32.const 54596
                    call $fn_284
                    unreachable
                  end
                  local.get 0
                  call $fn_3038
                end
                br 3 (;@3;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 3
              global.set 0
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=209
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=404
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=640
                  local.tee 2
                  i32.const 7
                  i32.le_u
                  if  ;; label = @8
                    local.get 0
                    call $fn_3038
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=632
                      local.tee 4
                      i32.eqz
                      if  ;; label = @10
                        i32.const 4
                        local.set 4
                        local.get 3
                        i32.const 12
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=608
                      local.set 6
                      i32.const 4
                      local.get 4
                      local.get 4
                      i32.const 4
                      i32.ge_u
                      select
                      local.tee 5
                      if  ;; label = @10
                        local.get 3
                        i32.const 12
                        i32.add
                        local.get 6
                        local.get 5
                        memory.copy
                      end
                      local.get 0
                      local.get 4
                      local.get 5
                      i32.sub
                      i32.store offset=632
                      local.get 0
                      local.get 2
                      local.get 5
                      i32.sub
                      local.tee 2
                      i32.store offset=640
                      local.get 0
                      local.get 5
                      local.get 6
                      i32.add
                      i32.store offset=608
                      local.get 4
                      i32.const 3
                      i32.gt_u
                      br_if 1 (;@8;)
                      i32.const 4
                      local.get 5
                      i32.sub
                      local.set 4
                      local.get 3
                      i32.const 12
                      i32.add
                      local.get 5
                      i32.add
                    end
                    local.set 7
                    local.get 0
                    i32.load offset=644
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=616
                    local.set 6
                    local.get 4
                    local.get 5
                    local.get 4
                    local.get 5
                    i32.lt_u
                    select
                    local.tee 4
                    if  ;; label = @9
                      local.get 7
                      local.get 6
                      local.get 4
                      memory.copy
                    end
                    local.get 0
                    local.get 5
                    local.get 4
                    i32.sub
                    i32.store offset=644
                    local.get 0
                    local.get 2
                    local.get 4
                    i32.sub
                    i32.store offset=640
                    local.get 0
                    local.get 4
                    local.get 6
                    i32.add
                    i32.store offset=616
                  end
                  local.get 3
                  i32.load8_u offset=12
                  i32.const 24
                  i32.shl
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 0
                    i32.const 61547
                    call $fn_284
                    unreachable
                  end
                  local.get 0
                  local.get 3
                  i32.load8_u offset=15
                  local.get 3
                  i32.load8_u offset=13
                  i32.const 16
                  i32.shl
                  i32.or
                  local.get 3
                  i32.load8_u offset=14
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 2
                  i32.or
                  i32.store offset=624
                  local.get 0
                  call $fn_831
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.const 8
                    i32.add
                    local.tee 2
                    i32.const 4
                    call $fn_452
                    local.get 0
                    local.get 2
                    i32.const 4
                    call $fn_317
                  end
                  local.get 3
                  i32.load offset=8 align=1
                  local.set 2
                  local.get 0
                  local.get 0
                  i32.load offset=208
                  i32.const 256
                  i32.or
                  i32.store offset=208
                  local.get 0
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
                  local.tee 2
                  i32.store offset=380
                  local.get 2
                  i32.const 1229209940
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.store offset=648
                    local.get 0
                    i32.load8_u offset=212
                    i32.const 8
                    i32.and
                    br_if 2 (;@6;)
                    local.get 0
                    i32.const 69688
                    call $fn_284
                    unreachable
                  end
                  local.get 0
                  local.get 0
                  i32.load offset=624
                  local.tee 2
                  i32.store offset=404
                end
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=632
                  local.tee 4
                  if  ;; label = @8
                    local.get 0
                    local.get 0
                    i32.load offset=608
                    local.get 2
                    local.get 4
                    local.get 2
                    local.get 4
                    i32.lt_u
                    select
                    local.tee 4
                    call $fn_317
                    local.get 0
                    local.get 0
                    i32.load offset=608
                    local.get 4
                    call $fn_4458
                    local.get 0
                    local.get 0
                    i32.load offset=404
                    local.get 4
                    i32.sub
                    local.tee 2
                    i32.store offset=404
                    local.get 0
                    local.get 0
                    i32.load offset=640
                    local.get 4
                    i32.sub
                    i32.store offset=640
                    local.get 0
                    local.get 0
                    i32.load offset=632
                    local.get 4
                    i32.sub
                    i32.store offset=632
                    local.get 0
                    local.get 4
                    local.get 0
                    i32.load offset=608
                    i32.add
                    i32.store offset=608
                    local.get 2
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=644
                  local.tee 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 0
                  i32.load offset=616
                  local.get 2
                  local.get 4
                  local.get 2
                  local.get 4
                  i32.lt_u
                  select
                  local.tee 2
                  call $fn_317
                  local.get 0
                  local.get 0
                  i32.load offset=616
                  local.get 2
                  call $fn_4458
                  local.get 0
                  local.get 0
                  i32.load offset=404
                  local.tee 4
                  local.get 2
                  i32.sub
                  i32.store offset=404
                  local.get 0
                  local.get 0
                  i32.load offset=640
                  local.get 2
                  i32.sub
                  i32.store offset=640
                  local.get 0
                  local.get 0
                  i32.load offset=644
                  local.get 2
                  i32.sub
                  i32.store offset=644
                  local.get 0
                  local.get 0
                  i32.load offset=616
                  local.get 2
                  i32.add
                  i32.store offset=616
                  local.get 2
                  local.get 4
                  i32.ne
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=640
                i32.const 3
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  call $fn_3038
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                call $fn_2590
                local.get 0
                i32.const 0
                i32.store offset=220
                local.get 0
                local.get 0
                i32.load offset=208
                i32.const -265
                i32.and
                i32.const 8
                i32.or
                i32.store offset=208
              end
              local.get 3
              i32.const 16
              i32.add
              global.set 0
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store offset=640
            return
          end
          local.get 0
          i32.load offset=640
          local.tee 4
          i32.const 8
          local.get 0
          i32.load8_u offset=437
          local.tee 5
          i32.sub
          local.tee 2
          local.get 2
          local.get 4
          i32.gt_u
          select
          local.set 2
          local.get 1
          i32.const 32
          i32.add
          local.tee 9
          local.get 5
          i32.add
          local.set 6
          block  ;; label = @4
            local.get 0
            i32.load offset=632
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=608
              local.set 8
              local.get 2
              local.get 7
              local.get 2
              local.get 7
              i32.lt_u
              select
              local.tee 3
              if  ;; label = @6
                local.get 6
                local.get 8
                local.get 3
                memory.copy
              end
              local.get 0
              local.get 7
              local.get 3
              i32.sub
              i32.store offset=632
              local.get 0
              local.get 4
              local.get 3
              i32.sub
              local.tee 4
              i32.store offset=640
              local.get 0
              local.get 3
              local.get 8
              i32.add
              i32.store offset=608
              local.get 3
              local.get 6
              i32.add
              local.set 6
              local.get 2
              local.get 3
              i32.sub
            else
              local.get 2
            end
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=644
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=616
            local.set 8
            local.get 3
            local.get 7
            local.get 3
            local.get 7
            i32.lt_u
            select
            local.tee 3
            if  ;; label = @5
              local.get 6
              local.get 8
              local.get 3
              memory.copy
            end
            local.get 0
            local.get 7
            local.get 3
            i32.sub
            i32.store offset=644
            local.get 0
            local.get 4
            local.get 3
            i32.sub
            i32.store offset=640
            local.get 0
            local.get 3
            local.get 8
            i32.add
            i32.store offset=616
          end
          local.get 0
          local.get 2
          local.get 5
          i32.add
          local.tee 3
          i32.store8 offset=437
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              local.get 5
              local.get 2
              call $fn_2592
              if  ;; label = @6
                local.get 5
                i32.const 3
                i32.le_u
                if  ;; label = @7
                  local.get 9
                  local.get 5
                  local.get 2
                  i32.const 4
                  i32.sub
                  call $fn_2592
                  br_if 2 (;@5;)
                end
                local.get 0
                i32.const 48892
                call $fn_284
                unreachable
              end
              local.get 3
              i32.const 255
              i32.and
              i32.const 8
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store offset=648
              end
              br 1 (;@4;)
            end
            local.get 0
            i32.const 61147
            call $fn_284
            unreachable
          end
        end
        local.get 0
        i32.load offset=640
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7671
  ;; Public source: portable::load_af16_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 340
  (func $fn_7671 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load64_zero align=1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7672
  ;; Initial table slot: 5346
  (func $fn_7672 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    i32.load offset=76
    local.tee 2
    local.get 0
    local.get 1
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5))
  ;; Function 7673
  ;; Public source: portable::load_af16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 339
  (func $fn_7673 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load64_zero align=1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7674
  ;; Public source: portable::gather_f16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 338
  (func $fn_7674 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i64 i64 i64 i64)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 0
    i32.const 3
    i32.shl
    i32.add
    i64.load
    local.tee 12
    i32.wrap_i64
    i32x4.splat
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.const 3
    i32.shl
    i32.add
    i64.load
    local.tee 13
    i32.wrap_i64
    i32x4.replace_lane 1
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.const 3
    i32.shl
    i32.add
    i64.load
    local.tee 14
    i32.wrap_i64
    i32x4.replace_lane 2
    local.get 2
    local.get 4
    i32x4.extract_lane 3
    i32.const 3
    i32.shl
    i32.add
    i64.load
    local.tee 15
    i32.wrap_i64
    i32x4.replace_lane 3
    local.tee 4
    v128.const i32x4 0x00007fff 0x00007fff 0x00007fff 0x00007fff
    v128.and
    local.tee 5
    i32.const 13
    i32x4.shl
    local.get 4
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    i32x4.gt_u
    v128.bitselect
    local.get 12
    i64x2.splat
    local.get 13
    i64x2.replace_lane 1
    local.tee 4
    local.get 14
    i64x2.splat
    local.get 15
    i64x2.replace_lane 1
    local.tee 5
    i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 6 7 14 15 22 23 30 31 0 1 0 1 0 1 0 1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7675
  ;; Public source: ProcessRows | third_party/externals/libwebp/src/dec/vp8l_dec.c | match: exact
  ;; Initial table slot: 5345
  (func $fn_7675 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=108
      local.tee 8
      i32.sub
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.load
      local.set 11
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=100
      local.tee 2
      local.get 8
      i32.mul
      i32.const 2
      i32.shl
      i32.add
      local.set 7
      local.get 0
      i32.load offset=20
      local.set 9
      block  ;; label = @2
        local.get 0
        i32.load offset=192
        local.tee 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.const 196
          i32.add
          local.tee 5
          local.get 3
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 20
          i32.mul
          i32.add
          local.get 8
          local.get 1
          local.get 7
          local.get 9
          call $fn_2354
          local.get 3
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 1
            i32.sub
            local.tee 6
            i32.const 20
            i32.mul
            i32.add
            local.get 8
            local.get 1
            local.get 9
            local.get 9
            call $fn_2354
            local.get 2
            i32.const 1
            i32.gt_u
            local.get 6
            local.set 2
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 7
        local.get 9
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 6
        i32.mul
        i32.const 2
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 7
        local.get 2
        memory.copy
      end
      local.get 1
      local.get 4
      i32.load offset=88
      local.tee 2
      local.get 1
      local.get 2
      i32.lt_s
      select
      local.tee 2
      local.get 0
      i32.load offset=108
      local.tee 5
      local.get 4
      i32.load offset=84
      local.tee 8
      local.get 5
      local.get 8
      i32.gt_s
      select
      local.tee 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      local.get 3
      i32.sub
      local.tee 6
      i32.store offset=16
      local.get 4
      local.get 3
      local.get 8
      i32.sub
      i32.store offset=8
      local.get 4
      local.get 4
      i32.load offset=80
      local.get 4
      i32.load offset=76
      local.tee 2
      i32.sub
      local.tee 7
      i32.store offset=12
      local.get 9
      local.get 11
      i32.const 2
      i32.shl
      local.tee 13
      local.get 8
      local.get 5
      i32.sub
      i32.mul
      i32.const 0
      local.get 5
      local.get 8
      i32.lt_s
      select
      i32.add
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 10
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.load
      local.tee 9
      i32.const 10
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.load offset=16
        local.get 2
        i32.load offset=20
        local.tee 14
        local.get 0
        i32.load offset=116
        i32.mul
        i32.add
        local.set 12
        block  ;; label = @3
          local.get 4
          i32.load offset=92
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.le_s
            if  ;; label = @5
              i32.const 0
              local.set 3
              br 2 (;@3;)
            end
            i32.const 0
            local.set 5
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 10
              local.get 5
              local.get 13
              i32.mul
              i32.add
              local.tee 7
              local.get 13
              local.get 0
              i32.load offset=284
              local.tee 11
              i32.load offset=44
              local.get 11
              i32.load offset=32
              local.tee 2
              local.get 11
              i32.load offset=24
              i32.add
              i32.const 1
              i32.sub
              local.get 2
              i32.div_s
              local.tee 11
              local.get 6
              local.get 5
              i32.sub
              local.tee 2
              local.get 2
              local.get 11
              i32.gt_s
              select
              call $fn_4538
              local.get 0
              i32.load offset=284
              local.get 2
              local.get 7
              local.get 13
              call $fn_1088
              local.get 5
              i32.add
              local.set 5
              i32.const 0
              local.set 15
              block  ;; label = @6
                local.get 0
                i32.load offset=284
                local.tee 4
                i32.const -64
                i32.sub
                local.tee 11
                i32.load
                local.get 4
                i32.load offset=56
                i32.ge_s
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=52
                local.set 8
                local.get 4
                i32.load offset=68
                local.set 7
                local.get 12
                local.get 3
                local.get 14
                i32.mul
                i32.add
                local.set 2
                loop  ;; label = @7
                  local.get 4
                  i32.load offset=24
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 4
                  call $fn_1184
                  local.get 7
                  local.get 8
                  i32.const 1
                  i32.const 1859628
                  i32.load
                  call_indirect (type 4)
                  local.get 7
                  local.get 8
                  local.get 9
                  local.get 2
                  call $fn_4529
                  local.get 15
                  i32.const 1
                  i32.add
                  local.set 15
                  local.get 2
                  local.get 14
                  i32.add
                  local.set 2
                  local.get 11
                  i32.load
                  local.get 4
                  i32.load offset=56
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 15
              i32.add
              local.set 3
              local.get 5
              local.get 6
              i32.lt_s
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 6
            local.set 2
            loop  ;; label = @5
              local.get 10
              local.get 7
              local.get 9
              local.get 12
              call $fn_4529
              local.get 12
              local.get 14
              i32.add
              local.set 12
              local.get 10
              local.get 13
              i32.add
              local.set 10
              local.get 2
              i32.const 1
              i32.gt_u
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.set 3
        end
        local.get 0
        local.get 0
        i32.load offset=116
        local.get 3
        i32.add
        i32.store offset=116
        local.get 0
        local.get 1
        i32.store offset=108
        return
      end
      local.get 0
      i32.load offset=116
      local.set 5
      block  ;; label = @2
        local.get 4
        i32.load offset=92
        if  ;; label = @3
          local.get 6
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 10
            local.get 13
            local.get 0
            i32.load offset=284
            local.tee 3
            i32.load offset=44
            local.get 3
            i32.load offset=32
            local.tee 2
            local.get 3
            i32.load offset=24
            i32.add
            i32.const 1
            i32.sub
            local.get 2
            i32.div_s
            local.tee 11
            local.get 6
            local.get 12
            i32.sub
            local.tee 3
            local.tee 2
            local.get 2
            local.get 11
            i32.gt_s
            select
            local.tee 2
            call $fn_4538
            local.get 2
            local.get 13
            i32.mul
            local.get 0
            i32.load offset=284
            local.get 3
            local.get 10
            local.get 13
            call $fn_1088
            local.get 12
            i32.add
            local.set 12
            i32.const 0
            local.set 15
            block  ;; label = @5
              local.get 0
              i32.load offset=284
              local.tee 4
              i32.const -64
              i32.sub
              local.tee 7
              i32.load
              local.get 4
              i32.load offset=56
              i32.ge_s
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=52
              local.set 14
              local.get 4
              i32.load offset=68
              local.tee 9
              i32.const 3
              i32.add
              local.set 11
              local.get 5
              local.set 2
              loop  ;; label = @6
                local.get 4
                i32.load offset=24
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
                local.get 4
                call $fn_1184
                local.get 9
                local.get 14
                i32.const 1
                i32.const 1859628
                i32.load
                call_indirect (type 4)
                local.get 9
                local.get 0
                i32.load offset=12
                local.tee 16
                i32.load offset=16
                local.get 16
                i32.load offset=32
                local.get 2
                i32.mul
                i32.add
                local.get 14
                i32.const 1866288
                i32.load
                call_indirect (type 4)
                local.get 9
                local.get 16
                i32.load offset=20
                local.get 2
                i32.const 1
                i32.shr_s
                local.tee 3
                local.get 16
                i32.load offset=36
                i32.mul
                i32.add
                local.get 16
                i32.load offset=24
                local.get 16
                i32.load offset=40
                local.get 3
                i32.mul
                i32.add
                local.get 14
                local.get 2
                i32.const -1
                i32.xor
                i32.const 1
                i32.and
                i32.const 1866292
                i32.load
                call_indirect (type 9)
                local.get 16
                i32.load offset=28
                local.tee 3
                if  ;; label = @7
                  local.get 11
                  i32.const 0
                  local.get 14
                  i32.const 1
                  local.get 3
                  local.get 16
                  i32.load offset=44
                  local.get 2
                  i32.mul
                  i32.add
                  i32.const 0
                  i32.const 1859652
                  i32.load
                  call_indirect (type 12)
                  drop
                end
                local.get 15
                i32.const 1
                i32.add
                local.set 15
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 7
                i32.load
                local.get 4
                i32.load offset=56
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 10
            i32.add
            local.set 10
            local.get 5
            local.get 15
            i32.add
            local.set 5
            local.get 6
            local.get 12
            i32.gt_s
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 10
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.load offset=16
          local.get 3
          i32.load offset=32
          local.get 5
          i32.mul
          i32.add
          local.get 7
          i32.const 1866288
          i32.load
          call_indirect (type 4)
          local.get 10
          local.get 3
          i32.load offset=20
          local.get 5
          i32.const 1
          i32.shr_s
          local.tee 2
          local.get 3
          i32.load offset=36
          i32.mul
          i32.add
          local.get 3
          i32.load offset=24
          local.get 3
          i32.load offset=40
          local.get 2
          i32.mul
          i32.add
          local.get 7
          local.get 5
          i32.const -1
          i32.xor
          i32.const 1
          i32.and
          i32.const 1866292
          i32.load
          call_indirect (type 9)
          local.get 3
          i32.load offset=28
          local.tee 2
          if  ;; label = @4
            local.get 10
            i32.const 3
            i32.add
            i32.const 0
            local.get 7
            i32.const 1
            local.get 2
            local.get 3
            i32.load offset=44
            local.get 5
            i32.mul
            i32.add
            i32.const 0
            i32.const 1859652
            i32.load
            call_indirect (type 12)
            drop
          end
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 10
          local.get 13
          i32.add
          local.set 10
          local.get 6
          i32.const 1
          i32.gt_u
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 5
      i32.store offset=116
    end
    local.get 0
    local.get 1
    i32.store offset=108)
  ;; Function 7676
  ;; Public source: ExtractAlphaRows | third_party/externals/libwebp/src/dec/vp8l_dec.c | match: exact
  ;; Initial table slot: 5344
  (func $fn_7676 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=108
    local.tee 3
    i32.sub
    local.tee 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 196
      i32.add
      local.set 13
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=100
      local.tee 2
      local.get 3
      i32.mul
      i32.const 2
      i32.shl
      i32.add
      local.set 10
      loop  ;; label = @2
        i32.const 16
        local.get 9
        local.get 9
        i32.const 16
        i32.ge_u
        select
        local.tee 11
        local.get 3
        i32.add
        local.set 12
        local.get 0
        i32.load offset=8
        local.tee 5
        i32.load
        local.tee 6
        local.get 11
        i32.mul
        local.set 14
        local.get 5
        i32.load offset=40
        local.tee 7
        i32.load offset=136
        local.get 3
        local.get 6
        i32.mul
        i32.add
        local.set 5
        local.get 0
        i32.load offset=20
        local.set 8
        block  ;; label = @3
          local.get 0
          i32.load offset=192
          local.tee 4
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 13
            local.get 4
            i32.const 1
            i32.sub
            local.tee 2
            i32.const 20
            i32.mul
            i32.add
            local.get 3
            local.get 12
            local.get 10
            local.get 8
            call $fn_2354
            local.get 4
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 13
              local.get 2
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 20
              i32.mul
              i32.add
              local.get 3
              local.get 12
              local.get 8
              local.get 8
              call $fn_2354
              local.get 2
              i32.const 1
              i32.gt_u
              local.get 4
              local.set 2
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 8
          local.get 10
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 11
          i32.mul
          i32.const 2
          i32.shl
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 10
          local.get 2
          memory.copy
        end
        local.get 8
        local.get 5
        local.get 14
        i32.const 1859656
        i32.load
        call_indirect (type 4)
        local.get 7
        i32.load offset=12
        if  ;; label = @3
          local.get 7
          i32.load offset=140
          local.set 2
          local.get 11
          i32.const 1
          i32.and
          if (result i32)  ;; label = @4
            local.get 2
            local.get 5
            local.get 5
            local.get 6
            local.get 7
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.const 1868048
            i32.add
            i32.load
            call_indirect (type 6)
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 5
            local.tee 2
            local.get 6
            i32.add
          else
            local.get 5
          end
          local.set 4
          local.get 9
          i32.const 1
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 4
              local.get 4
              local.get 6
              local.get 7
              i32.load offset=12
              i32.const 2
              i32.shl
              i32.const 1868048
              i32.add
              i32.load
              call_indirect (type 6)
              local.get 4
              local.get 4
              local.get 6
              i32.add
              local.tee 2
              local.get 2
              local.get 6
              local.get 7
              i32.load offset=12
              i32.const 2
              i32.shl
              i32.const 1868048
              i32.add
              i32.load
              call_indirect (type 6)
              local.get 2
              local.get 6
              i32.add
              local.set 4
              local.get 2
              local.set 5
              local.get 3
              i32.const 2
              i32.add
              local.tee 3
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          local.get 5
          i32.store offset=140
        end
        local.get 10
        local.get 0
        i32.load offset=100
        local.tee 2
        local.get 11
        i32.mul
        i32.const 2
        i32.shl
        i32.add
        local.set 10
        local.get 12
        local.set 3
        local.get 9
        local.get 11
        i32.sub
        local.tee 9
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    i32.store offset=108
    local.get 0
    local.get 1
    i32.store offset=116)
  ;; Function 7677
  ;; Public source: portable::store_f16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 337
  (func $fn_7677 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    i32.load
    local.get 14
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 3
    i32.shl
    i32.add
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 14
    local.get 4
    f32x4.abs
    local.tee 12
    i32.const 13
    i32x4.shr_u
    local.get 4
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    local.get 5
    f32x4.abs
    local.tee 12
    i32.const 13
    i32x4.shr_u
    local.get 5
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    i8x16.shuffle 0 1 16 17 4 5 20 21 8 9 24 25 12 13 28 29
    local.tee 12
    local.get 6
    f32x4.abs
    local.tee 13
    i32.const 13
    i32x4.shr_u
    local.get 6
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 13
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    local.get 7
    f32x4.abs
    local.tee 13
    i32.const 13
    i32x4.shr_u
    local.get 7
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 13
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    i8x16.shuffle 0 1 16 17 4 5 20 21 8 9 24 25 12 13 28 29
    local.tee 13
    i8x16.shuffle 8 9 10 11 24 25 26 27 12 13 14 15 28 29 30 31
    v128.store offset=16 align=2
    local.get 14
    local.get 12
    local.get 13
    i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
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
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7678
  ;; Initial table slot: 5343
  (func $fn_7678 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 15
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 2
        i32.const 11
        i32.mul
        i32.add
        local.set 12
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.load offset=4
        local.set 10
        loop  ;; label = @3
          local.get 12
          i32.load8_u
          local.set 7
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 6
            local.get 0
            i32.load offset=20
            i32.lt_u
            if  ;; label = @5
              local.get 6
              i32.load align=1
              local.set 9
              local.get 0
              local.get 6
              i32.const 3
              i32.add
              i32.store offset=12
              local.get 0
              local.get 0
              i32.load
              i32.const 24
              i32.shl
              local.get 9
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 9
              i32.const 24
              i32.shl
              local.get 9
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shr_u
              i32.or
              i32.store
              local.get 2
              i32.const 24
              i32.add
              local.set 2
              br 1 (;@4;)
            end
            local.get 0
            call $fn_457
            local.get 0
            i32.load offset=8
            local.set 2
          end
          local.get 0
          local.get 2
          block (result i32)  ;; label = @4
            local.get 7
            local.get 10
            i32.mul
            i32.const 8
            i32.shr_u
            local.tee 9
            local.get 0
            i32.load
            local.tee 8
            local.get 2
            i32.shr_u
            i32.ge_u
            local.tee 7
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.const -1
              i32.xor
              local.get 2
              i32.shl
              local.get 8
              i32.add
              local.tee 8
              i32.store
              local.get 10
              local.get 9
              i32.sub
              br 1 (;@4;)
            end
            local.get 9
            i32.const 1
            i32.add
          end
          local.tee 6
          i32.clz
          i32.const 24
          i32.xor
          local.tee 9
          i32.sub
          local.tee 2
          i32.store offset=8
          local.get 0
          local.get 6
          local.get 9
          i32.shl
          i32.const 1
          i32.sub
          local.tee 10
          i32.store offset=4
          local.get 4
          local.tee 9
          local.set 6
          local.get 7
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 12
            i32.load8_u offset=1
            local.set 7
            block  ;; label = @5
              local.get 2
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=12
              local.tee 6
              local.get 0
              i32.load offset=20
              i32.lt_u
              if  ;; label = @6
                local.get 6
                i32.load align=1
                local.set 4
                local.get 0
                local.get 6
                i32.const 3
                i32.add
                i32.store offset=12
                local.get 0
                local.get 8
                i32.const 24
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 4
                i32.const 24
                i32.shl
                local.get 4
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                i32.or
                i32.const 8
                i32.shr_u
                i32.or
                local.tee 8
                i32.store
                local.get 2
                i32.const 24
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              call $fn_457
              local.get 0
              i32.load
              local.set 8
              local.get 0
              i32.load offset=8
              local.set 2
            end
            local.get 0
            local.get 2
            block (result i32)  ;; label = @5
              local.get 8
              local.get 2
              i32.shr_u
              local.tee 11
              local.get 7
              local.get 10
              i32.mul
              i32.const 8
              i32.shr_u
              local.tee 6
              i32.gt_u
              if  ;; label = @6
                local.get 0
                local.get 6
                i32.const -1
                i32.xor
                local.get 2
                i32.shl
                local.get 8
                i32.add
                local.tee 8
                i32.store
                local.get 10
                local.get 6
                i32.sub
                br 1 (;@5;)
              end
              local.get 6
              i32.const 1
              i32.add
            end
            local.tee 4
            i32.clz
            i32.const 24
            i32.xor
            local.tee 7
            i32.sub
            local.tee 2
            i32.store offset=8
            local.get 0
            local.get 4
            local.get 7
            i32.shl
            i32.const 1
            i32.sub
            local.tee 10
            i32.store offset=4
            local.get 1
            local.get 9
            i32.const 1
            i32.add
            local.tee 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 7
            local.get 6
            local.get 11
            i32.ge_u
            if  ;; label = @5
              i32.const 16
              local.set 6
              local.get 7
              local.set 12
              local.get 4
              local.tee 9
              i32.const 16
              i32.ne
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
          end
          local.get 12
          i32.load8_u offset=2
          local.set 13
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 11
            local.get 0
            i32.load offset=20
            i32.lt_u
            if  ;; label = @5
              local.get 11
              i32.load align=1
              local.set 6
              local.get 0
              local.get 11
              i32.const 3
              i32.add
              i32.store offset=12
              local.get 0
              local.get 8
              i32.const 24
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shr_u
              i32.or
              local.tee 8
              i32.store
              local.get 2
              i32.const 24
              i32.add
              local.set 2
              br 1 (;@4;)
            end
            local.get 0
            call $fn_457
            local.get 0
            i32.load
            local.set 8
            local.get 0
            i32.load offset=8
            local.set 2
          end
          local.get 0
          local.get 2
          block (result i32)  ;; label = @4
            local.get 8
            local.get 2
            i32.shr_u
            local.tee 14
            local.get 10
            local.get 13
            i32.mul
            i32.const 8
            i32.shr_u
            local.tee 11
            i32.gt_u
            if  ;; label = @5
              local.get 0
              local.get 11
              i32.const -1
              i32.xor
              local.get 2
              i32.shl
              local.get 8
              i32.add
              i32.store
              local.get 10
              local.get 11
              i32.sub
              br 1 (;@4;)
            end
            local.get 11
            i32.const 1
            i32.add
          end
          local.tee 8
          i32.clz
          i32.const 24
          i32.xor
          local.tee 2
          i32.sub
          local.tee 6
          i32.store offset=8
          local.get 0
          local.get 8
          local.get 2
          i32.shl
          i32.const 1
          i32.sub
          i32.store offset=4
          block (result i32)  ;; label = @4
            local.get 11
            local.get 14
            i32.ge_u
            if  ;; label = @5
              i32.const 1
              local.set 8
              local.get 7
              i32.const 11
              i32.add
              br 1 (;@4;)
            end
            local.get 0
            local.get 12
            call $fn_4473
            local.set 8
            local.get 0
            i32.load offset=8
            local.set 6
            local.get 7
            i32.const 22
            i32.add
          end
          local.set 12
          block  ;; label = @4
            local.get 6
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 7
            local.get 0
            i32.load offset=20
            i32.lt_u
            if  ;; label = @5
              local.get 7
              i32.load align=1
              local.set 2
              local.get 0
              local.get 7
              i32.const 3
              i32.add
              i32.store offset=12
              local.get 0
              local.get 0
              i32.load
              i32.const 24
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 2
              i32.const 24
              i32.shl
              local.get 2
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shr_u
              i32.or
              i32.store
              local.get 6
              i32.const 24
              i32.add
              local.set 6
              br 1 (;@4;)
            end
            local.get 0
            call $fn_457
            local.get 0
            i32.load offset=8
            local.set 6
          end
          local.get 0
          local.get 6
          i32.const 1
          i32.sub
          local.tee 2
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=4
          local.tee 10
          i32.const 1
          i32.shr_u
          local.tee 11
          local.get 0
          i32.load
          local.tee 13
          local.get 6
          i32.shr_u
          i32.sub
          i32.const 31
          i32.shr_s
          local.tee 7
          local.get 10
          i32.add
          i32.const 1
          i32.or
          local.tee 10
          i32.store offset=4
          local.get 0
          local.get 13
          local.get 7
          local.get 11
          i32.const 1
          i32.add
          i32.and
          local.get 6
          i32.shl
          i32.sub
          i32.store
          local.get 5
          local.get 9
          i32.const 841872
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.add
          local.get 3
          local.get 9
          i32.const 0
          i32.gt_s
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 7
          local.get 8
          i32.xor
          local.get 7
          i32.sub
          i32.mul
          i32.store16
          local.get 9
          i32.const 15
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 16
      local.set 6
    end
    local.get 6)
  ;; Function 7679
  ;; Initial table slot: 5342
  (func $fn_7679 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 15
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 2
        i32.const 11
        i32.mul
        i32.add
        local.set 12
        local.get 0
        i32.load offset=8
        local.set 6
        local.get 0
        i32.load offset=4
        local.set 9
        loop  ;; label = @3
          local.get 12
          i32.load8_u
          block  ;; label = @4
            local.get 6
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 11
            local.get 0
            i32.load offset=20
            i32.lt_u
            if  ;; label = @5
              local.get 11
              i32.load align=1
              local.set 2
              local.get 0
              local.get 11
              i32.const 3
              i32.add
              i32.store offset=12
              local.get 0
              local.get 6
              i32.const 24
              i32.add
              local.tee 6
              i32.store offset=8
              local.get 0
              local.get 0
              i32.load
              i32.const 24
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 2
              i32.const 24
              i32.shl
              local.get 2
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shr_u
              i32.or
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            call $fn_457
            local.get 0
            i32.load offset=8
            local.set 6
          end
          local.get 9
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 2
          local.get 0
          i32.load
          local.tee 8
          local.get 6
          i32.shr_u
          i32.ge_u
          local.tee 10
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 6
            i32.shl
            i32.sub
            local.tee 8
            i32.store
            local.get 9
            local.get 2
            i32.sub
            local.set 2
          end
          local.get 2
          i32.const 126
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 2
            i32.const 838016
            i32.add
            i32.load8_u
            i32.sub
            local.tee 6
            i32.store offset=8
            local.get 2
            i32.const 838144
            i32.add
            i32.load8_u
            local.set 2
          end
          local.get 0
          local.get 2
          i32.store offset=4
          local.get 4
          local.tee 11
          local.set 7
          local.get 10
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 12
            i32.load8_u offset=1
            local.set 9
            block  ;; label = @5
              local.get 6
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=12
              local.tee 7
              local.get 0
              i32.load offset=20
              i32.lt_u
              if  ;; label = @6
                local.get 7
                i32.load align=1
                local.set 4
                local.get 0
                local.get 6
                i32.const 24
                i32.add
                local.tee 6
                i32.store offset=8
                local.get 0
                local.get 7
                i32.const 3
                i32.add
                i32.store offset=12
                local.get 0
                local.get 8
                i32.const 24
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 4
                i32.const 24
                i32.shl
                local.get 4
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                i32.or
                i32.const 8
                i32.shr_u
                i32.or
                local.tee 8
                i32.store
                br 1 (;@5;)
              end
              local.get 0
              call $fn_457
              local.get 0
              i32.load
              local.set 8
              local.get 0
              i32.load offset=8
              local.set 6
            end
            block (result i32)  ;; label = @5
              local.get 8
              local.get 6
              i32.shr_u
              local.tee 10
              local.get 2
              local.get 9
              i32.mul
              i32.const 8
              i32.shr_u
              local.tee 7
              i32.le_u
              if  ;; label = @6
                local.get 7
                br 1 (;@5;)
              end
              local.get 0
              local.get 8
              local.get 7
              i32.const 1
              i32.add
              local.tee 4
              local.get 6
              i32.shl
              i32.sub
              local.tee 8
              i32.store
              local.get 2
              local.get 4
              i32.sub
            end
            local.tee 2
            i32.const 126
            i32.le_u
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 2
              i32.const 838016
              i32.add
              i32.load8_u
              i32.sub
              local.tee 6
              i32.store offset=8
              local.get 2
              i32.const 838144
              i32.add
              i32.load8_u
              local.set 2
            end
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            local.get 11
            i32.const 1
            i32.add
            local.tee 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 9
            local.get 7
            local.get 10
            i32.ge_u
            if  ;; label = @5
              i32.const 16
              local.set 7
              local.get 9
              local.set 12
              local.get 4
              local.tee 11
              i32.const 16
              i32.ne
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
          end
          local.get 12
          i32.load8_u offset=2
          local.set 13
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 7
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 10
            local.get 0
            i32.load offset=20
            i32.lt_u
            if  ;; label = @5
              local.get 10
              i32.load align=1
              local.set 6
              local.get 0
              local.get 7
              i32.const 24
              i32.add
              local.tee 7
              i32.store offset=8
              local.get 0
              local.get 10
              i32.const 3
              i32.add
              i32.store offset=12
              local.get 0
              local.get 8
              i32.const 24
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shr_u
              i32.or
              local.tee 8
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            call $fn_457
            local.get 0
            i32.load
            local.set 8
            local.get 0
            i32.load offset=8
            local.set 7
          end
          local.get 2
          local.get 13
          i32.mul
          i32.const 8
          i32.shr_u
          local.tee 10
          local.set 6
          local.get 10
          local.get 8
          local.get 7
          i32.shr_u
          local.tee 13
          i32.lt_u
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 10
            i32.const 1
            i32.add
            local.tee 6
            local.get 7
            i32.shl
            i32.sub
            i32.store
            local.get 2
            local.get 6
            i32.sub
            local.set 6
          end
          local.get 0
          local.get 6
          i32.const 126
          i32.le_u
          if (result i32)  ;; label = @4
            local.get 0
            local.get 7
            local.get 6
            i32.const 838016
            i32.add
            i32.load8_u
            i32.sub
            local.tee 7
            i32.store offset=8
            local.get 6
            i32.const 838144
            i32.add
            i32.load8_u
          else
            local.get 6
          end
          i32.store offset=4
          block (result i32)  ;; label = @4
            local.get 10
            local.get 13
            i32.ge_u
            if  ;; label = @5
              i32.const 1
              local.set 8
              local.get 9
              i32.const 11
              i32.add
              br 1 (;@4;)
            end
            local.get 0
            local.get 12
            call $fn_4473
            local.set 8
            local.get 0
            i32.load offset=8
            local.set 7
            local.get 9
            i32.const 22
            i32.add
          end
          local.set 12
          block  ;; label = @4
            local.get 7
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 9
            local.get 0
            i32.load offset=20
            i32.lt_u
            if  ;; label = @5
              local.get 9
              i32.load align=1
              local.set 2
              local.get 0
              local.get 9
              i32.const 3
              i32.add
              i32.store offset=12
              local.get 0
              local.get 0
              i32.load
              i32.const 24
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 2
              i32.const 24
              i32.shl
              local.get 2
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shr_u
              i32.or
              i32.store
              local.get 7
              i32.const 24
              i32.add
              local.set 7
              br 1 (;@4;)
            end
            local.get 0
            call $fn_457
            local.get 0
            i32.load offset=8
            local.set 7
          end
          local.get 0
          local.get 7
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=4
          local.tee 9
          i32.const 1
          i32.shr_u
          local.tee 10
          local.get 0
          i32.load
          local.tee 13
          local.get 7
          i32.shr_u
          i32.sub
          i32.const 31
          i32.shr_s
          local.tee 2
          local.get 9
          i32.add
          i32.const 1
          i32.or
          local.tee 9
          i32.store offset=4
          local.get 0
          local.get 13
          local.get 2
          local.get 10
          i32.const 1
          i32.add
          i32.and
          local.get 7
          i32.shl
          i32.sub
          i32.store
          local.get 5
          local.get 11
          i32.const 841872
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.add
          local.get 3
          local.get 11
          i32.const 0
          i32.gt_s
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 2
          local.get 8
          i32.xor
          local.get 2
          i32.sub
          i32.mul
          i32.store16
          local.get 11
          i32.const 15
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 16
      local.set 7
    end
    local.get 7)
  ;; Function 7680
  ;; Public source: portable::load_f16_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 336
  (func $fn_7680 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 3
    i32.shl
    i32.add
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    v128.load align=1
    local.tee 4
    local.get 1
    v128.load offset=16 align=1
    local.tee 5
    i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 6 7 14 15 22 23 30 31 0 1 0 1 0 1 0 1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7681
  ;; Public source: EmitAlphaRGB | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5340
  (func $fn_7681 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 6
      i32.load
      local.tee 7
      i32.const 4
      i32.eq
      local.get 7
      i32.const 9
      i32.eq
      i32.or
      local.set 8
      local.get 0
      i32.load offset=16
      local.set 1
      local.get 0
      i32.load offset=8
      local.set 3
      local.get 0
      i32.load offset=12
      local.set 9
      block  ;; label = @2
        local.get 0
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 4
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.sub
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.sub
          local.set 4
          local.get 5
          local.get 0
          i32.load
          i32.sub
          local.set 5
          local.get 1
        end
        local.set 2
        local.get 1
        local.get 3
        i32.add
        local.tee 1
        local.get 4
        i32.sub
        local.get 2
        local.get 0
        i32.load offset=88
        local.get 1
        local.get 0
        i32.load offset=84
        i32.add
        i32.eq
        select
        local.set 1
      end
      local.get 5
      local.get 0
      i32.load
      local.get 9
      local.get 1
      local.get 6
      i32.load offset=16
      local.get 6
      i32.load offset=20
      local.tee 2
      local.get 4
      i32.mul
      i32.add
      local.tee 0
      i32.const 0
      i32.const 3
      local.get 8
      select
      i32.add
      local.get 2
      i32.const 1859644
      i32.load
      call_indirect (type 12)
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 11
      i32.sub
      i32.const -4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 8
      local.get 9
      local.get 1
      local.get 6
      i32.load offset=20
      i32.const 1859636
      i32.load
      call_indirect (type 9)
    end
    i32.const 0)
  ;; Function 7682
  ;; Public source: EmitAlphaYUV | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5339
  (func $fn_7682 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 6
    i32.load offset=28
    local.tee 7
    local.get 6
    i32.load offset=44
    local.tee 3
    local.get 0
    i32.load offset=8
    i32.mul
    i32.add
    local.set 2
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 0
    i32.load offset=12
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 5
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 4
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 2147483646
          i32.and
          local.set 7
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 1
            i32.eqz
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 5
              local.get 1
              memory.copy
            end
            local.get 5
            local.get 0
            i32.load
            i32.add
            local.set 5
            local.get 2
            local.get 6
            i32.load offset=44
            i32.add
            local.set 2
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 5
              local.get 1
              memory.copy
            end
            local.get 2
            local.get 6
            i32.load offset=44
            i32.add
            local.set 2
            local.get 5
            local.get 0
            i32.load
            i32.add
            local.set 5
            local.get 3
            i32.const 2
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 5
        local.get 1
        memory.copy
        i32.const 0
        return
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 8
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 2147483640
        i32.and
        local.set 6
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 1
          i32.eqz
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 255
            local.get 1
            memory.fill
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 7
      i32.and
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          i32.const 255
          local.get 1
          memory.fill
        end
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 7683
  ;; Public source: EmitAlphaRGBA4444 | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5338
  (func $fn_7683 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 7
      local.get 0
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 3
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 1
            i32.sub
            br 1 (;@3;)
          end
          local.get 4
          i32.const 1
          i32.sub
          local.set 3
          local.get 5
          local.get 0
          i32.load
          i32.sub
          local.set 5
          local.get 7
        end
        local.set 2
        local.get 4
        local.get 7
        i32.add
        local.tee 4
        local.get 3
        i32.sub
        local.get 2
        local.get 0
        i32.load offset=88
        local.get 4
        local.get 0
        i32.load offset=84
        i32.add
        i32.eq
        select
        local.set 7
      end
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 8
      i32.load
      local.get 6
      i32.const 1
      i32.shl
      local.set 13
      local.get 6
      local.get 6
      i32.const 3
      i32.and
      local.tee 1
      i32.const 4
      local.get 1
      select
      i32.sub
      local.set 10
      i32.const 15
      local.set 1
      local.get 6
      i32.const 5
      i32.lt_u
      local.set 14
      local.get 8
      i32.load offset=16
      local.get 8
      i32.load offset=20
      local.get 3
      i32.mul
      i32.add
      local.tee 15
      local.set 3
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 14
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            local.get 3
            local.get 5
            local.get 6
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 5
            local.get 3
            local.get 13
            i32.add
            i32.const 1
            i32.sub
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 0
            br 1 (;@3;)
          end
          v128.const i32x4 0xffffff00 0x00000000 0x00000000 0x00000000
          local.get 1
          i8x16.replace_lane 0
          local.set 19
          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
          local.set 20
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 20
            i32.const 1
            i32x4.shl
            local.tee 18
            i32x4.extract_lane 0
            i32.add
            local.tee 1
            local.get 1
            v128.load64_zero align=1
            local.get 18
            i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
            v128.const i32x4 0xf0f0f0f0 0xf0f0f0f0 0xf0f0f0f0 0xf0f0f0f0
            v128.and
            local.get 2
            local.get 5
            i32.add
            v128.load32_zero align=1
            i32.const 4
            i8x16.shr_u
            local.tee 17
            v128.or
            local.tee 21
            v128.store8_lane 0
            local.get 3
            local.get 18
            i32x4.extract_lane 1
            i32.add
            local.get 21
            v128.store8_lane 1
            local.get 3
            local.get 18
            i32x4.extract_lane 2
            i32.add
            local.get 21
            v128.store8_lane 2
            local.get 3
            local.get 18
            i32x4.extract_lane 3
            i32.add
            local.get 21
            v128.store8_lane 3
            local.get 20
            v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
            i32x4.add
            local.set 20
            local.get 19
            local.get 17
            v128.and
            local.set 19
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 19
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 17
          local.get 17
          local.get 17
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          v128.and
          local.tee 17
          local.get 17
          local.get 17
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          v128.and
          i32x4.extract_lane 0
          local.set 1
          local.get 10
        end
        local.tee 2
        i32.const 1
        i32.add
        local.set 4
        local.get 6
        local.get 2
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 9
          local.get 2
          local.get 5
          i32.add
          i32.load8_u
          i32.const 4
          i32.shr_u
          local.tee 2
          local.get 9
          i32.load8_u
          i32.const 240
          i32.and
          i32.or
          i32.store8
          local.get 1
          local.get 2
          i32.and
          local.set 1
          local.get 4
          local.set 2
        end
        local.get 4
        local.get 6
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.tee 4
            local.get 2
            local.get 5
            i32.add
            i32.load8_u
            i32.const 4
            i32.shr_u
            local.tee 16
            local.get 4
            i32.load8_u
            i32.const 240
            i32.and
            i32.or
            i32.store8
            local.get 3
            local.get 2
            i32.const 1
            i32.add
            local.tee 4
            i32.const 1
            i32.shl
            i32.add
            local.tee 9
            local.get 4
            local.get 5
            i32.add
            i32.load8_u
            i32.const 4
            i32.shr_u
            local.tee 4
            local.get 9
            i32.load8_u
            i32.const 240
            i32.and
            i32.or
            i32.store8
            local.get 1
            local.get 16
            i32.and
            local.get 4
            i32.and
            local.set 1
            local.get 2
            i32.const 2
            i32.add
            local.tee 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 8
        i32.load offset=20
        local.tee 2
        i32.add
        local.set 3
        local.get 5
        local.get 0
        i32.load
        i32.add
        local.set 5
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 15
      i32.eq
      br_if 0 (;@1;)
      i32.const 11
      i32.sub
      i32.const -4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 15
      local.get 6
      local.get 7
      local.get 2
      i32.const 1859640
      i32.load
      call_indirect (type 6)
    end
    i32.const 0)
  ;; Function 7684
  ;; Public source: EmitYUV | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5337
  (func $fn_7684 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 1
    i32.load offset=24
    local.set 6
    local.get 1
    i32.load offset=40
    local.set 7
    local.get 1
    i32.load offset=20
    local.set 2
    local.get 1
    i32.load offset=36
    local.set 3
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=32
    local.get 1
    i32.load offset=16
    local.get 1
    i32.load offset=32
    local.tee 4
    local.get 0
    i32.load offset=8
    local.tee 5
    i32.mul
    i32.add
    local.get 4
    local.get 0
    i32.load offset=12
    local.tee 4
    local.get 0
    i32.load offset=16
    local.tee 8
    call $via_image_encode_to_bytes_1186
    local.get 0
    i32.load offset=24
    local.get 0
    i32.load offset=36
    local.get 2
    local.get 3
    local.get 5
    i32.const 1
    i32.shr_s
    local.tee 5
    i32.mul
    i32.add
    local.get 1
    i32.load offset=36
    local.get 4
    i32.const 1
    i32.add
    i32.const 2
    i32.div_s
    local.tee 2
    local.get 8
    i32.const 1
    i32.add
    i32.const 2
    i32.div_s
    local.tee 3
    call $via_image_encode_to_bytes_1186
    local.get 0
    i32.load offset=28
    local.get 0
    i32.load offset=36
    local.get 6
    local.get 5
    local.get 7
    i32.mul
    i32.add
    local.get 1
    i32.load offset=40
    local.get 2
    local.get 3
    call $via_image_encode_to_bytes_1186
    local.get 0
    i32.load offset=16)
  ;; Function 7685
  ;; Public source: EmitFancyRGB | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5336
  (func $fn_7685 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    i32.load offset=12
    local.tee 7
    i32.const 1
    i32.add
    i32.const 2
    i32.div_s
    local.set 12
    local.get 1
    i32.load
    local.tee 9
    i32.load offset=16
    local.get 9
    i32.load offset=20
    local.tee 10
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.mul
    i32.add
    local.set 6
    local.get 9
    i32.load
    i32.const 2
    i32.shl
    i32.const 1859680
    i32.add
    i32.load
    local.set 11
    local.get 0
    i32.load offset=28
    local.set 4
    local.get 0
    i32.load offset=24
    local.set 5
    local.get 0
    i32.load offset=20
    local.set 8
    block (result i32)  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 0
        local.get 5
        local.get 4
        local.get 5
        local.get 4
        local.get 6
        i32.const 0
        local.get 7
        local.get 11
        call_indirect (type 21)
        local.get 2
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.get 8
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load offset=12
      local.get 5
      local.get 4
      local.get 6
      local.get 10
      i32.sub
      local.get 6
      local.get 7
      local.get 11
      call_indirect (type 21)
      local.get 2
      i32.const 1
      i32.add
    end
    local.set 10
    local.get 2
    local.get 3
    i32.add
    local.set 13
    local.get 2
    i32.const 3
    i32.ge_s
    if  ;; label = @1
      local.get 3
      i32.const 2
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 8
        local.get 0
        i32.load offset=32
        local.tee 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 8
        local.get 3
        i32.sub
        local.get 8
        local.get 5
        local.get 4
        local.get 5
        local.get 0
        i32.load offset=36
        local.tee 3
        i32.add
        local.tee 5
        local.get 3
        local.get 4
        i32.add
        local.tee 4
        local.get 6
        local.get 9
        i32.load offset=20
        local.tee 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 6
        local.get 3
        i32.sub
        local.get 6
        local.get 7
        local.get 11
        call_indirect (type 21)
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 13
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 8
    local.get 0
    i32.load offset=32
    i32.add
    local.set 2
    local.get 0
    i32.load offset=88
    local.get 0
    i32.load offset=84
    local.get 13
    i32.add
    i32.gt_s
    if  ;; label = @1
      local.get 7
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.get 2
        local.get 7
        memory.copy
      end
      local.get 12
      i32.eqz
      local.tee 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 5
        local.get 12
        memory.copy
      end
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 4
        local.get 12
        memory.copy
      end
      local.get 10
      i32.const 1
      i32.sub
      return
    end
    local.get 13
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 0
      local.get 5
      local.get 4
      local.get 5
      local.get 4
      local.get 6
      local.get 9
      i32.load offset=20
      i32.add
      i32.const 0
      local.get 7
      local.get 11
      call_indirect (type 21)
    end
    local.get 10)
  ;; Function 7686
  ;; Public source: EmitSampledRGB | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5335
  (func $fn_7686 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.set 2
    local.get 0
    i32.load offset=32
    local.set 9
    local.get 0
    i32.load offset=24
    local.set 5
    local.get 0
    i32.load offset=28
    local.set 6
    local.get 0
    i32.load offset=36
    local.set 10
    local.get 1
    i32.load
    local.tee 3
    i32.load offset=20
    local.tee 1
    local.get 0
    i32.load offset=8
    i32.mul
    local.get 3
    i32.load offset=16
    i32.add
    local.set 4
    local.get 0
    i32.load offset=12
    local.set 7
    local.get 3
    i32.load
    i32.const 2
    i32.shl
    i32.const 1866224
    i32.add
    i32.load
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 8
        i32.const 2147483646
        i32.and
        local.set 12
        loop  ;; label = @3
          local.get 2
          local.get 5
          local.get 6
          local.get 4
          local.get 7
          local.get 3
          call_indirect (type 9)
          local.get 2
          local.get 9
          i32.add
          local.tee 2
          local.get 5
          local.get 6
          local.get 1
          local.get 4
          i32.add
          local.tee 4
          local.get 7
          local.get 3
          call_indirect (type 9)
          local.get 5
          local.get 10
          i32.add
          local.set 5
          local.get 6
          local.get 10
          i32.add
          local.set 6
          local.get 1
          local.get 4
          i32.add
          local.set 4
          local.get 2
          local.get 9
          i32.add
          local.set 2
          local.get 11
          i32.const 2
          i32.add
          local.tee 11
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      local.get 6
      local.get 4
      local.get 7
      local.get 3
      call_indirect (type 9)
    end
    local.get 0
    i32.load offset=16)
  ;; Function 7687
  ;; Public source: EmitRescaledAlphaYUV | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5334
  (func $fn_7687 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 6
    i32.load offset=28
    local.tee 7
    local.get 6
    i32.load offset=44
    local.tee 4
    local.get 1
    i32.load offset=16
    local.tee 8
    i32.mul
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 5
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=36
        local.set 4
        local.get 0
        i32.load
        local.set 7
        local.get 6
        i32.load offset=32
        local.set 9
        local.get 6
        i32.load offset=16
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 5
          local.get 4
          local.get 2
          local.get 5
          local.get 7
          call $fn_1088
          local.tee 11
          local.get 7
          i32.mul
          i32.add
          local.set 5
          local.get 4
          call $fn_2343
          local.get 0
          i32.add
          local.set 0
          local.get 2
          local.get 11
          i32.sub
          local.tee 2
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 0
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 8
        local.get 9
        i32.mul
        i32.add
        local.get 6
        i32.load offset=32
        local.get 3
        local.get 6
        i32.load offset=44
        local.get 1
        i32.load offset=36
        i32.load offset=52
        local.get 0
        i32.const 1
        call $fn_4537
        i32.const 0
        return
      end
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      local.set 0
      local.get 2
      i32.const 8
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483640
        i32.and
        local.set 6
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          i32.eqz
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 255
            local.get 0
            memory.fill
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 7
      i32.and
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 0
        if  ;; label = @3
          local.get 3
          i32.const 255
          local.get 0
          memory.fill
        end
        local.get 3
        local.get 4
        i32.add
        local.set 3
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 7688
  ;; Public source: portable::load_f16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 335
  (func $fn_7688 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 3
    i32.shl
    i32.add
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    v128.load align=1
    local.tee 4
    local.get 1
    v128.load offset=16 align=1
    local.tee 5
    i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
    local.tee 6
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 7
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 6
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    local.get 5
    i8x16.shuffle 6 7 14 15 22 23 30 31 0 1 0 1 0 1 0 1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7689
  ;; Initial table slot: 5333
  (func $fn_7689 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=24
    local.set 4
    local.get 0
    i32.load offset=16
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load
      i32.load
      local.tee 2
      i32.const 12
      i32.le_u
      i32.const 0
      i32.const 1
      local.get 2
      i32.shl
      i32.const 4154
      i32.and
      select
      i32.eqz
      local.get 2
      i32.const 11
      i32.sub
      i32.const -4
      i32.lt_u
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=104
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=32
      local.get 2
      local.get 0
      i32.load
      local.get 0
      i32.load offset=12
      local.get 3
      i32.const 0
      call $fn_4537
    end
    local.get 3
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_s
    local.set 5
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.set 6
      local.get 0
      i32.load offset=20
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 4
        local.get 3
        local.get 2
        local.get 6
        call $fn_1088
        local.tee 8
        local.get 6
        i32.mul
        i32.add
        local.set 2
        local.get 4
        call $fn_2343
        local.get 7
        i32.add
        local.set 7
        local.get 3
        local.get 8
        i32.sub
        local.tee 3
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=28
      local.set 4
      local.get 0
      i32.load offset=36
      local.set 6
      local.get 0
      i32.load offset=24
      local.set 3
      local.get 5
      local.set 2
      loop  ;; label = @2
        local.get 4
        local.get 2
        local.get 3
        local.get 6
        call $fn_1088
        local.set 8
        local.get 4
        call $fn_2343
        drop
        local.get 3
        local.get 6
        local.get 8
        i32.mul
        i32.add
        local.set 3
        local.get 2
        local.get 8
        i32.sub
        local.tee 2
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 1
      i32.load offset=32
      local.set 1
      local.get 0
      i32.load offset=36
      local.set 2
      local.get 0
      i32.load offset=28
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 5
        local.get 3
        local.get 2
        call $fn_1088
        local.set 0
        local.get 1
        call $fn_2343
        drop
        local.get 3
        local.get 0
        local.get 2
        i32.mul
        i32.add
        local.set 3
        local.get 5
        local.get 0
        i32.sub
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7)
  ;; Function 7690
  ;; Public source: ExportAlpha | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5332
  (func $fn_7690 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 4
      i32.const -64
      i32.sub
      i32.load
      local.get 4
      i32.load offset=56
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 6
      i32.load
      local.tee 3
      i32.const 4
      i32.eq
      local.get 3
      i32.const 9
      i32.eq
      i32.or
      local.set 8
      local.get 3
      i32.const 7
      i32.sub
      local.get 6
      i32.load offset=16
      local.get 6
      i32.load offset=20
      local.tee 7
      local.get 1
      i32.mul
      i32.add
      local.set 9
      local.get 4
      i32.load offset=52
      local.set 10
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.load offset=24
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 9
        i32.const 0
        i32.const 3
        local.get 8
        select
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 4
          call $fn_1184
          local.get 0
          i32.load offset=36
          i32.load offset=68
          i32.const 0
          local.get 10
          i32.const 1
          local.get 1
          i32.const 0
          i32.const 1859644
          i32.load
          call_indirect (type 12)
          local.get 5
          i32.or
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 6
          i32.load offset=20
          local.set 7
          local.get 0
          i32.load offset=36
          local.tee 4
          i32.const -64
          i32.sub
          i32.load
          local.get 4
          i32.load offset=56
          i32.ge_s
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=24
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 1
          local.get 7
          i32.add
          local.set 1
          local.get 2
          local.get 3
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 8
      local.get 10
      local.get 3
      local.get 7
      i32.const 1859636
      i32.load
      call_indirect (type 9)
    end
    local.get 3)
  ;; Function 7691
  ;; Public source: ExportAlphaRGBA4444 | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5331
  (func $fn_7691 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 3
      i32.const -64
      i32.sub
      i32.load
      local.get 3
      i32.load offset=56
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=52
      local.tee 7
      i32.const 0
      i32.le_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.load offset=24
          i32.const 0
          i32.gt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 4
          i32.le_s
          br_if 2 (;@1;)
          local.get 3
          call $fn_1184
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.load offset=36
          local.tee 3
          i32.const -64
          i32.sub
          i32.load
          local.get 3
          i32.load offset=56
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 8
      i32.load
      i32.const 7
      i32.sub
      local.get 7
      i32.const 2147483646
      i32.and
      local.set 11
      local.get 7
      i32.const 1
      i32.and
      local.set 12
      i32.const 15
      local.set 5
      local.get 8
      i32.load offset=16
      local.get 8
      i32.load offset=20
      local.get 1
      i32.mul
      i32.add
      local.tee 13
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=24
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          call $fn_1184
          i32.const 0
          local.set 3
          i32.const 0
          local.set 9
          local.get 7
          i32.const 1
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              local.tee 6
              local.get 0
              i32.load offset=36
              i32.load offset=68
              local.get 3
              i32.add
              i32.load8_u
              i32.const 4
              i32.shr_u
              local.tee 14
              local.get 6
              i32.load8_u
              i32.const 240
              i32.and
              i32.or
              i32.store8
              local.get 1
              local.get 3
              i32.const 1
              i32.or
              local.tee 6
              i32.const 1
              i32.shl
              i32.add
              local.tee 15
              local.get 0
              i32.load offset=36
              i32.load offset=68
              local.get 6
              i32.add
              i32.load8_u
              i32.const 4
              i32.shr_u
              local.tee 6
              local.get 15
              i32.load8_u
              i32.const 240
              i32.and
              i32.or
              i32.store8
              local.get 5
              local.get 14
              i32.and
              local.get 6
              i32.and
              local.set 5
              local.get 3
              i32.const 2
              i32.add
              local.set 3
              local.get 9
              i32.const 2
              i32.add
              local.tee 9
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            local.tee 9
            local.get 0
            i32.load offset=36
            i32.load offset=68
            local.get 3
            i32.add
            i32.load8_u
            i32.const 4
            i32.shr_u
            local.tee 3
            local.get 9
            i32.load8_u
            i32.const 240
            i32.and
            i32.or
            i32.store8
            local.get 3
            local.get 5
            i32.and
            local.set 5
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 1
          local.get 8
          i32.load offset=20
          i32.add
          local.set 1
          local.get 0
          i32.load offset=36
          local.tee 3
          i32.const -64
          i32.sub
          i32.load
          local.get 3
          i32.load offset=56
          i32.lt_s
          br_if 1 (;@2;)
        end
      end
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      i32.const 15
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 7
      local.get 4
      local.get 8
      i32.load offset=20
      i32.const 1859640
      i32.load
      call_indirect (type 6)
    end
    local.get 4)
  ;; Function 7692
  ;; Public source: EmitRescaledAlphaRGB | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5330
  (func $fn_7692 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.get 2
      i32.add
      local.set 4
      local.get 1
      i32.load offset=36
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=8
        local.tee 5
        local.get 3
        i32.load offset=60
        local.tee 6
        i32.sub
        i32.add
        local.get 0
        i32.load offset=104
        local.get 0
        i32.load
        local.tee 7
        local.get 6
        local.get 5
        i32.sub
        i32.mul
        i32.add
        local.get 7
        call $fn_1088
        drop
        local.get 2
        local.get 1
        local.get 4
        local.get 2
        i32.sub
        local.get 2
        local.get 1
        i32.load offset=52
        call_indirect (type 5)
        i32.sub
        local.tee 2
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 7693
  ;; Public source: EmitRescaledRGB | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5329
  (func $fn_7693 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 8
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 8
    i32.const 1
    i32.add
    i32.const 1
    i32.shr_s
    local.set 11
    local.get 1
    i32.load offset=24
    local.set 2
    loop  ;; label = @1
      local.get 2
      local.get 8
      local.get 7
      i32.sub
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=32
      local.tee 2
      local.get 7
      i32.mul
      i32.add
      local.get 2
      call $fn_1088
      local.get 1
      i32.load offset=28
      local.tee 4
      local.tee 2
      i32.load offset=32
      local.tee 3
      local.get 2
      i32.load offset=24
      i32.add
      i32.const 1
      i32.sub
      local.get 3
      i32.div_s
      local.tee 3
      local.get 11
      local.get 6
      i32.sub
      local.tee 2
      local.get 2
      local.get 3
      i32.gt_s
      select
      if  ;; label = @2
        local.get 4
        local.get 2
        local.get 0
        i32.load offset=24
        local.get 0
        i32.load offset=36
        local.tee 3
        local.get 6
        i32.mul
        i32.add
        local.get 3
        call $fn_1088
        local.get 1
        i32.load offset=32
        local.get 2
        local.get 0
        i32.load offset=28
        local.get 0
        i32.load offset=36
        local.tee 2
        local.get 6
        i32.mul
        i32.add
        local.get 2
        call $fn_1088
        drop
        local.get 6
        i32.add
        local.set 6
      end
      local.get 7
      i32.add
      local.set 7
      local.get 1
      i32.load
      local.tee 5
      i32.load
      local.set 4
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        local.tee 2
        i32.load offset=56
        local.get 2
        i32.const -64
        i32.sub
        i32.load
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 2
        i32.shl
        i32.const 1859744
        i32.add
        i32.load
        local.set 12
        local.get 5
        i32.load offset=16
        local.get 5
        i32.load offset=20
        local.get 1
        i32.load offset=16
        local.get 9
        i32.add
        i32.mul
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 2
          i32.load offset=24
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=28
          local.tee 10
          i32.const -64
          i32.sub
          i32.load
          local.get 10
          i32.load offset=56
          i32.ge_s
          br_if 1 (;@2;)
          local.get 10
          i32.load offset=24
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          local.get 2
          call $fn_1184
          local.get 1
          i32.load offset=28
          call $fn_1184
          local.get 1
          i32.load offset=32
          call $fn_1184
          local.get 1
          i32.load offset=24
          local.tee 2
          i32.load offset=68
          local.get 1
          i32.load offset=28
          i32.load offset=68
          local.get 1
          i32.load offset=32
          i32.load offset=68
          local.get 4
          local.get 2
          i32.load offset=52
          local.get 12
          call_indirect (type 9)
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 4
          local.get 5
          i32.load offset=20
          i32.add
          local.set 4
          local.get 1
          i32.load offset=24
          local.tee 2
          i32.const -64
          i32.sub
          i32.load
          local.get 2
          i32.load offset=56
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 9
      i32.add
      local.set 9
      local.get 7
      local.get 8
      i32.lt_s
      br_if 0 (;@1;)
    end
    local.get 9)
  ;; Function 7694
  ;; Public source: CustomPut | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5328
  (func $fn_7694 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=40
      local.tee 1
      local.get 1
      i32.load offset=44
      call_indirect (type 3)
      local.set 2
      local.get 1
      i32.load offset=48
      local.tee 3
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        call_indirect (type 5)
        drop
      end
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 2
      i32.add
      i32.store offset=16
      i32.const 1
      local.set 1
    end
    local.get 1)
  ;; Function 7695
  ;; Initial table slot: 5327
  (func $fn_7695 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 1
        i32.load
        i32.load
        local.tee 3
        i32.const 12
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        i32.shl
        i32.const 4154
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=40 align=4
        i32.const 11
        br 1 (;@1;)
      end
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=4
      i32.const 12
      i32.const 11
      local.get 3
      i32.const 11
      i32.sub
      i32.const -4
      i32.lt_u
      local.tee 4
      select
    end
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.get 0
      local.get 2
      call $fn_4467
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 11
      i32.sub
      i32.const -4
      i32.lt_u
      local.get 4
      i32.or
      i32.eqz
      if  ;; label = @2
        call $fn_4536
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=92
        if  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          i32.load
          local.tee 4
          i32.const 1
          i32.sub
          local.tee 5
          i32.const 12
          i32.lt_u
          i32.const 2077
          local.get 5
          i32.shr_u
          i32.and
          local.set 7
          local.get 3
          i32.const 10
          i32.le_u
          if  ;; label = @4
            i32.const 0
            local.set 5
            i32.const 252
            i32.const 336
            local.get 7
            i32.eqz
            local.get 4
            i32.const 11
            i32.sub
            i32.const -4
            i32.lt_u
            i32.and
            local.tee 7
            select
            local.tee 6
            i32.const 31
            i32.add
            i64.extend_i32_u
            i64.const 3
            i64.const 4
            local.get 7
            select
            local.tee 15
            local.get 0
            i32.load offset=96
            local.tee 2
            i64.extend_i32_s
            i64.mul
            i64.add
            local.get 2
            i32.const 1
            i32.shl
            local.tee 10
            i64.extend_i32_u
            local.get 15
            i64.mul
            local.tee 15
            i64.const 2
            i64.shl
            i64.add
            local.tee 16
            i64.const 4294967295
            i64.gt_u
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=16
            local.set 8
            local.get 0
            i32.load offset=12
            local.set 9
            local.get 0
            i32.load offset=100
            local.set 4
            local.get 1
            i64.const 1
            local.get 16
            i32.wrap_i64
            local.tee 11
            call $via_image_encode_to_bytes_282
            local.tee 3
            i32.store offset=40
            local.get 3
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 3
            local.get 11
            i32.add
            local.get 6
            i32.sub
            i32.const -32
            i32.and
            local.tee 6
            i32.store offset=24
            local.get 1
            local.get 6
            i32.const 168
            i32.add
            i32.store offset=32
            local.get 1
            local.get 6
            i32.const 84
            i32.add
            i32.store offset=28
            local.get 1
            i32.const 0
            local.get 6
            i32.const 252
            i32.add
            local.get 7
            select
            i32.store offset=36
            local.get 6
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=16
            local.get 3
            local.get 15
            i32.wrap_i64
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            local.get 2
            local.get 4
            i32.const 0
            i32.const 1
            local.get 3
            call $fn_1183
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=28
            local.get 9
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_s
            local.tee 9
            local.get 8
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_s
            local.tee 8
            local.get 2
            local.get 6
            i32.add
            local.get 2
            local.get 4
            i32.const 0
            i32.const 1
            local.get 3
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            call $fn_1183
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=32
            local.get 9
            local.get 8
            local.get 6
            local.get 10
            i32.add
            local.get 2
            local.get 4
            i32.const 0
            i32.const 1
            local.get 3
            local.get 2
            i32.const 4
            i32.shl
            i32.add
            call $fn_1183
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 5329
            i32.store offset=44
            i32.const 1827888
            i32.load
            local.tee 5
            i32.const 1827896
            i32.load
            i32.ne
            if  ;; label = @5
              i32.const 1859756
              i32.const 5145
              i32.store
              i32.const 1859748
              i32.const 5146
              i32.store
              i32.const 1859784
              i32.const 5147
              i32.store
              i32.const 1859780
              i32.const 5148
              i32.store
              i32.const 1859776
              i32.const 5145
              i32.store
              i32.const 1859772
              i32.const 5146
              i32.store
              i32.const 1859768
              i32.const 5149
              i32.store
              i32.const 1859764
              i32.const 5147
              i32.store
              i32.const 1859760
              i32.const 5148
              i32.store
              i32.const 1859752
              i32.const 5150
              i32.store
              i32.const 1859744
              i32.const 5151
              i32.store
              i32.const 1827896
              local.get 5
              i32.store
            end
            i32.const 1
            local.set 5
            local.get 7
            br_if 3 (;@1;)
            i32.const 0
            local.set 5
            local.get 1
            i32.load offset=36
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=16
            local.get 6
            local.get 2
            i32.const 3
            i32.mul
            i32.add
            local.get 2
            local.get 4
            i32.const 0
            i32.const 1
            local.get 3
            local.get 2
            i32.const 24
            i32.mul
            i32.add
            call $fn_1183
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 5330
            i32.store offset=48
            local.get 1
            i32.const 5331
            i32.const 5331
            i32.const 5332
            local.get 1
            i32.load
            i32.load
            local.tee 0
            i32.const 10
            i32.eq
            select
            local.get 0
            i32.const 5
            i32.eq
            select
            i32.store offset=52
            br 2 (;@2;)
          end
          i32.const 0
          local.set 5
          i64.const 0
          local.get 0
          i32.load offset=96
          local.tee 6
          i32.const 1
          i32.shl
          local.tee 10
          i64.extend_i32_u
          local.tee 15
          local.get 7
          i32.eqz
          local.get 4
          i32.const 11
          i32.sub
          i32.const -4
          i32.lt_u
          i32.and
          local.tee 3
          select
          local.get 15
          i64.add
          local.get 6
          i32.const 1
          i32.add
          local.tee 8
          i32.const -2
          i32.and
          local.tee 9
          i32.const 1
          i32.shl
          local.tee 11
          i64.extend_i32_u
          i64.add
          i64.const 2
          i64.shl
          i64.const 283
          i64.const 367
          local.get 3
          select
          i64.add
          local.tee 15
          i64.const 4294967295
          i64.gt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=16
          local.set 12
          local.get 0
          i32.load offset=12
          local.set 13
          local.get 0
          i32.load offset=100
          local.set 7
          local.get 1
          i64.const 1
          local.get 15
          i32.wrap_i64
          local.tee 14
          call $via_image_encode_to_bytes_282
          local.tee 4
          i32.store offset=40
          local.get 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          local.get 14
          i32.add
          i32.const -283
          i32.const -367
          local.get 3
          select
          i32.add
          i32.const 31
          i32.add
          i32.const -32
          i32.and
          local.tee 5
          i32.store offset=24
          local.get 1
          local.get 5
          i32.const 168
          i32.add
          i32.store offset=32
          local.get 1
          local.get 5
          i32.const 84
          i32.add
          i32.store offset=28
          local.get 1
          i32.const 0
          local.get 5
          i32.const 252
          i32.add
          local.get 3
          select
          i32.store offset=36
          local.get 5
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=16
          local.get 2
          i32.load offset=16
          local.get 6
          local.get 7
          local.get 2
          i32.load offset=32
          i32.const 1
          local.get 4
          call $fn_1183
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 1
          i32.load offset=28
          local.get 13
          i32.const 1
          i32.add
          i32.const 1
          i32.shr_s
          local.tee 13
          local.get 12
          i32.const 1
          i32.add
          i32.const 1
          i32.shr_s
          local.tee 12
          local.get 2
          i32.load offset=20
          local.get 8
          i32.const 1
          i32.shr_s
          local.tee 8
          local.get 7
          i32.const 1
          i32.add
          i32.const 1
          i32.shr_s
          local.tee 14
          local.get 2
          i32.load offset=36
          i32.const 1
          local.get 4
          local.get 10
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          call $fn_1183
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          i32.const 1
          local.set 5
          local.get 1
          i32.load offset=32
          local.get 13
          local.get 12
          local.get 2
          i32.load offset=24
          local.get 8
          local.get 14
          local.get 2
          i32.load offset=40
          i32.const 1
          local.get 4
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          call $fn_1183
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 1
          i32.const 5333
          i32.store offset=44
          local.get 3
          br_if 2 (;@1;)
          i32.const 0
          local.set 5
          local.get 1
          i32.load offset=36
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=16
          local.get 2
          i32.load offset=28
          local.get 6
          local.get 7
          local.get 2
          i32.load offset=44
          i32.const 1
          local.get 4
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          call $fn_1183
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.const 5334
          i32.store offset=48
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 3
          i32.const 10
          i32.le_u
          if  ;; label = @4
            i32.const 1827888
            i32.load
            local.tee 2
            i32.const 1827936
            i32.load
            i32.ne
            if  ;; label = @5
              i32.const 1866264
              i32.const 5194
              i32.store
              i32.const 1866260
              i32.const 5195
              i32.store
              i32.const 1866256
              i32.const 5196
              i32.store
              i32.const 1866252
              i32.const 5197
              i32.store
              i32.const 1866248
              i32.const 5198
              i32.store
              i32.const 1866244
              i32.const 5194
              i32.store
              i32.const 1866240
              i32.const 5195
              i32.store
              i32.const 1866236
              i32.const 5196
              i32.store
              i32.const 1866232
              i32.const 5199
              i32.store
              i32.const 1866228
              i32.const 5197
              i32.store
              i32.const 1866224
              i32.const 5200
              i32.store
              i32.const 1827936
              local.get 2
              i32.store
            end
            local.get 1
            i32.const 5335
            i32.store offset=44
            local.get 0
            i32.load offset=56
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i64.const 1
            local.get 0
            i32.load offset=12
            local.tee 2
            i32.const 1
            i32.add
            local.tee 6
            i32.const -2
            i32.and
            local.get 2
            i32.add
            call $via_image_encode_to_bytes_282
            local.tee 2
            i32.store offset=40
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 2
            i32.store offset=4
            local.get 0
            i32.load offset=12
            local.set 0
            local.get 1
            i32.const 5336
            i32.store offset=44
            local.get 1
            local.get 0
            local.get 2
            i32.add
            local.tee 0
            i32.store offset=8
            local.get 1
            local.get 0
            local.get 6
            i32.const 1
            i32.shr_s
            i32.add
            i32.store offset=12
            call $fn_4536
            br 1 (;@3;)
          end
          local.get 1
          i32.const 5337
          i32.store offset=44
        end
        i32.const 1
        local.set 5
        local.get 4
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 5
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
          local.get 1
          i32.const 5338
          i32.store offset=48
          br 1 (;@2;)
        end
        local.get 1
        i32.const 5339
        i32.const 5340
        local.get 3
        i32.const 10
        i32.gt_u
        local.tee 0
        select
        i32.store offset=48
        local.get 0
        br_if 1 (;@1;)
      end
      call $via_image_encode_to_bytes_1009
      i32.const 1
      local.set 5
    end
    local.get 5)
  ;; Function 7696
  ;; Public source: CustomTeardown | third_party/externals/libwebp/src/dec/io_dec.c | match: exact
  ;; Initial table slot: 5326
  (func $fn_7696 (type 0) (param i32)
    local.get 0
    i32.load offset=40
    local.tee 0
    i32.load offset=40
    call $free
    local.get 0
    i32.const 0
    i32.store offset=40)
  ;; Function 7697
  ;; Public source: portable::gather_rg1616(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 334
  (func $fn_7697 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 4
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x37800080 0x37800080 0x37800080 0x37800080
    f32x4.mul
    local.get 4
    i32.const 16
    i32x4.shr_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x37800080 0x37800080 0x37800080 0x37800080
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7698
  ;; Public source: portable::store_rg1616(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 333
  (func $fn_7698 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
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
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x477fff00 0x477fff00 0x477fff00 0x477fff00
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x477fff00 0x477fff00 0x477fff00 0x477fff00
    local.get 12
    v128.const i32x4 0x477fff00 0x477fff00 0x477fff00 0x477fff00
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0x477fff00 0x477fff00 0x477fff00 0x477fff00
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x477fff00 0x477fff00 0x477fff00 0x477fff00
    local.get 12
    v128.const i32x4 0x477fff00 0x477fff00 0x477fff00 0x477fff00
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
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
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7699
  ;; Public source: portable::load_rg1616_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 332
  (func $fn_7699 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load align=1
    local.tee 4
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x37800080 0x37800080 0x37800080 0x37800080
    f32x4.mul
    local.get 4
    i32.const 16
    i32x4.shr_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x37800080 0x37800080 0x37800080 0x37800080
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
