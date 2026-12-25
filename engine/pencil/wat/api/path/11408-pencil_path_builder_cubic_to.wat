  ;; Function 11408
  ;; Exports: Sg = pencil_path_builder_cubic_to
  (func $pencil_path_builder_cubic_to (type 160) (param $builder i32) (param $control1X f32) (param $control1Y f32) (param $control2X f32) (param $control2Y f32) (param $endX f32) (param $endY f32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get $control1Y
    f32.store offset=44
    local.get 7
    local.get $control1X
    f32.store offset=40
    local.get 7
    local.get $control2Y
    f32.store offset=36
    local.get 7
    local.get $control2X
    f32.store offset=32
    local.get 7
    local.get $endY
    f32.store offset=28
    local.get 7
    local.get $endX
    f32.store offset=24
    local.get 7
    local.get 7
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 7
    local.get 7
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load offset=24 align=4
    i64.store
    local.get $builder
    local.get 7
    i32.const 16
    i32.add
    local.get 7
    i32.const 8
    i32.add
    local.get 7
    call $fn_870
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
