  ;; Function 11333
  ;; Public source: portable::lowp::matrix_perspective(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 815
  (func $fn_11333 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    local.tee 11
    f32x4.mul
    local.get 1
    v128.load32_splat offset=8
    local.tee 12
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    local.tee 13
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 3
    local.get 1
    v128.load32_splat offset=24
    local.tee 14
    f32x4.mul
    local.get 1
    v128.load32_splat offset=32
    local.tee 15
    local.get 5
    local.get 1
    v128.load32_splat offset=28
    local.tee 16
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.div
    local.tee 17
    f32x4.mul
    local.get 4
    local.get 11
    f32x4.mul
    local.get 12
    local.get 6
    local.get 13
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 4
    local.get 14
    f32x4.mul
    local.get 15
    local.get 6
    local.get 16
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.div
    local.tee 11
    f32x4.mul
    local.get 3
    local.get 1
    v128.load32_splat offset=12
    local.tee 3
    f32x4.mul
    local.get 1
    v128.load32_splat offset=20
    local.tee 12
    local.get 5
    local.get 1
    v128.load32_splat offset=16
    local.tee 5
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 17
    f32x4.mul
    local.get 4
    local.get 3
    f32x4.mul
    local.get 12
    local.get 6
    local.get 5
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 11
    f32x4.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
