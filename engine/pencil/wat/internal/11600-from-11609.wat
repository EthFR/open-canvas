  ;; Function 11609
  ;; Public source: portable::lowp::lerp_1_float(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 789
  (func $fn_11609 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    f32.load
    f32.const 0x1.fep+7 (;=255;)
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    i32.trunc_sat_f32_u
    local.tee 1
    i16x8.splat
    local.tee 11
    local.get 3
    i16x8.mul
    i32.const 255
    local.get 1
    i32.sub
    i16x8.splat
    local.tee 3
    local.get 7
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    local.get 4
    i16x8.mul
    local.get 3
    local.get 8
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    local.get 5
    i16x8.mul
    local.get 3
    local.get 9
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    local.get 6
    i16x8.mul
    local.get 3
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
