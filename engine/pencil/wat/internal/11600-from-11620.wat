  ;; Function 11620
  ;; Public source: portable::lowp::lerp_565(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 788
  (func $fn_11620 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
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
    local.tee 11
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00f800f8 0x00f800f8 0x00f800f8 0x00f800f8
    v128.and
    local.get 11
    i32.const 13
    i16x8.shr_u
    v128.or
    local.tee 12
    local.get 3
    i16x8.mul
    local.get 12
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.xor
    local.get 7
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    i32.const 5
    i16x8.shr_u
    v128.const i32x4 0x003f003f 0x003f003f 0x003f003f 0x003f003f
    v128.and
    local.tee 3
    i32.const 2
    i16x8.shl
    local.get 3
    i32.const 4
    i16x8.shr_u
    v128.or
    local.tee 3
    local.get 4
    i16x8.mul
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.xor
    local.get 8
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    v128.const i32x4 0x001f001f 0x001f001f 0x001f001f 0x001f001f
    v128.and
    local.tee 4
    i32.const 3
    i16x8.shl
    local.get 4
    i32.const 2
    i16x8.shr_u
    v128.or
    local.tee 4
    local.get 5
    i16x8.mul
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.xor
    local.get 9
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 12
    local.get 3
    local.get 4
    i16x8.min_u
    i16x8.min_u
    local.get 12
    local.get 3
    local.get 4
    i16x8.max_u
    i16x8.max_u
    local.get 6
    local.get 10
    i16x8.lt_u
    v128.bitselect
    local.tee 3
    local.get 6
    i16x8.mul
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.xor
    local.get 10
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
