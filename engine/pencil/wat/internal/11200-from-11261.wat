  ;; Function 11261
  ;; Public source: portable::lowp::repeat_x_1(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 822
  (func $fn_11261 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 3
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 11
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 11
    f32x4.lt
    v128.bitselect
    f32x4.sub
    f32x4.sub
    f32x4.pmax
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 4
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 3
    f32x4.lt
    v128.bitselect
    f32x4.sub
    f32x4.sub
    f32x4.pmax
    f32x4.pmin
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
