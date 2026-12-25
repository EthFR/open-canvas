  ;; Function 11355
  ;; Public source: portable::lowp::matrix_scale_translate(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 813
  (func $fn_11355 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=8
    local.tee 11
    local.get 3
    local.get 1
    v128.load32_splat
    local.tee 3
    f32x4.mul
    f32x4.add
    local.get 11
    local.get 4
    local.get 3
    f32x4.mul
    f32x4.add
    local.get 1
    v128.load32_splat offset=12
    local.tee 3
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 3
    local.get 6
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
