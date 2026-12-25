  ;; Function 11393
  ;; Exports: Th = pencil_path_builder_r_quad_to
  (func $pencil_path_builder_r_quad_to (type 46) (param $builder i32) (param $deltaX1 f32) (param $deltaY1 f32) (param $deltaX2 f32) (param $deltaY2 f32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $deltaY1
    f32.store offset=28
    local.get 5
    local.get $deltaX1
    f32.store offset=24
    local.get 5
    local.get $deltaY2
    f32.store offset=20
    local.get 5
    local.get $deltaX2
    f32.store offset=16
    local.get 5
    local.get 5
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 5
    local.get 5
    i64.load offset=16 align=4
    i64.store
    local.get $builder
    local.get 5
    i32.const 8
    i32.add
    local.get 5
    call $via_path_builder_r_quad_to_3492
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
