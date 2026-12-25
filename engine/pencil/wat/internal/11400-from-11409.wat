  ;; Function 11409
  ;; Public source: portable::lowp::hardlight(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 808
  (func $fn_11409 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 7
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 6
    i16x8.sub
    local.tee 11
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 10
    i16x8.sub
    local.tee 12
    local.get 3
    i16x8.mul
    i16x8.add
    local.get 6
    local.get 3
    i16x8.sub
    local.get 7
    local.get 10
    i16x8.sub
    i16x8.mul
    i32.const 1
    i16x8.shl
    local.get 10
    local.get 6
    i16x8.mul
    local.tee 13
    i16x8.add
    local.get 7
    local.get 3
    i32.const 1
    i16x8.shl
    local.tee 3
    i16x8.mul
    local.get 3
    local.get 6
    i16x8.gt_u
    v128.bitselect
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 8
    local.get 11
    i16x8.mul
    local.get 12
    local.get 4
    i16x8.mul
    i16x8.add
    local.get 6
    local.get 4
    i16x8.sub
    local.get 8
    local.get 10
    i16x8.sub
    i16x8.mul
    i32.const 1
    i16x8.shl
    local.get 13
    i16x8.add
    local.get 8
    local.get 4
    i32.const 1
    i16x8.shl
    local.tee 3
    i16x8.mul
    local.get 3
    local.get 6
    i16x8.gt_u
    v128.bitselect
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 9
    local.get 11
    i16x8.mul
    local.get 12
    local.get 5
    i16x8.mul
    i16x8.add
    local.get 6
    local.get 5
    i16x8.sub
    local.get 9
    local.get 10
    i16x8.sub
    i16x8.mul
    i32.const 1
    i16x8.shl
    local.get 13
    i16x8.add
    local.get 9
    local.get 5
    i32.const 1
    i16x8.shl
    local.tee 3
    i16x8.mul
    local.get 3
    local.get 6
    i16x8.gt_u
    v128.bitselect
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 10
    local.get 11
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    i16x8.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
