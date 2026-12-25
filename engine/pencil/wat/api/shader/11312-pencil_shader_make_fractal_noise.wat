  ;; Function 11312
  ;; Exports: Mi = pencil_shader_make_fractal_noise
  (func $pencil_shader_make_fractal_noise (type 159) (param f32 f32 i32 f32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 4
    i32.store offset=8
    local.get 6
    local.get 5
    i32.store offset=12
    local.get 6
    i32.const 4
    i32.add
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    i32.const 8
    i32.add
    i32.const 0
    local.get 5
    i32.const 0
    i32.gt_s
    select
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    call $via_shader_make_fractal_noise_5181
    local.get 6
    i32.load offset=4
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
