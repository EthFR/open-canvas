  ;; Function 11422
  ;; Exports: Wh = pencil_path_builder_add_circle
  (func $pencil_path_builder_add_circle (type 96) (param $builder i32) (param $centerX f32) (param $centerY f32) (param $radius f32) (param $counterClockwise i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $centerY
    f32.store offset=12
    local.get 5
    local.get $centerX
    f32.store offset=8
    local.get 5
    local.get 5
    i64.load offset=8 align=4
    i64.store
    local.get $builder
    local.get 5
    local.get $radius
    local.get $counterClockwise
    i32.const 0
    i32.ne
    call $fn_5597
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
