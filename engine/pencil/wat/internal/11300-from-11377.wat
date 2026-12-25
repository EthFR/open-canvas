  ;; Function 11377
  ;; Public source: portable::lowp::srcover_rgba_8888(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 811
  (func $fn_11377 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 11
    v128.load align=4
    local.tee 8
    i32.const 24
    i32x4.shr_u
    local.get 11
    v128.load offset=16 align=4
    local.tee 9
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 10
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 6
    i16x8.sub
    local.tee 7
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    i16x8.add
    local.tee 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    i32.const 8
    i16x8.shl
    local.get 8
    i32.const 16
    i32x4.shr_u
    local.get 9
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 12
    local.get 7
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 5
    i16x8.add
    local.tee 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.or
    local.tee 13
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
    i32.const 16
    i32x4.shl
    local.get 8
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 9
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 8
    i32.const 8
    i16x8.shr_u
    local.tee 9
    local.get 7
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 4
    i16x8.add
    local.tee 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    i32.const 8
    i16x8.shl
    local.get 8
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 8
    local.get 7
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 3
    i16x8.add
    local.tee 7
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.or
    local.tee 3
    i32x4.extend_low_i16x8_u
    v128.or
    v128.store align=4
    local.get 11
    local.get 13
    local.get 3
    i8x16.shuffle 8 9 0 1 10 11 0 1 12 13 0 1 14 15 0 1
    i32.const 16
    i32x4.shl
    local.get 3
    i32x4.extend_high_i16x8_u
    v128.or
    v128.store offset=16 align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 7
    local.get 4
    local.get 5
    local.get 6
    local.get 8
    local.get 9
    local.get 12
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
