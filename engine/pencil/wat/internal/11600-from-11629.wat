  ;; Function 11629
  ;; Public source: portable::lowp::lerp_u8(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 787
  (func $fn_11629 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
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
    local.tee 3
    i16x8.mul
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.xor
    local.tee 11
    local.get 7
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 4
    local.get 3
    i16x8.mul
    local.get 11
    local.get 8
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 5
    local.get 3
    i16x8.mul
    local.get 11
    local.get 9
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    local.get 3
    i16x8.mul
    local.get 11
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
