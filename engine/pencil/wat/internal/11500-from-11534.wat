  ;; Function 11534
  ;; Public source: portable::lowp::srcin(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 796
  (func $fn_11534 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 10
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
    local.get 10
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
    local.get 10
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
    local.get 10
    local.get 6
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
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
