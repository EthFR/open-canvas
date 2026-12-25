  ;; Function 11400
  ;; Exports: Rg = pencil_path_builder_quad_to
  (func $pencil_path_builder_quad_to (type 46) (param $builder i32) (param $controlX f32) (param $controlY f32) (param $endX f32) (param $endY f32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $controlY
    f32.store offset=28
    local.get 5
    local.get $controlX
    f32.store offset=24
    local.get 5
    local.get $endY
    f32.store offset=20
    local.get 5
    local.get $endX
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
    call $fn_694
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
