  ;; Function 11414
  ;; Exports: Yh = pencil_path_builder_arc_to_rotated
  (func $pencil_path_builder_arc_to_rotated (type 161) (param $builder i32) (param $radiusX f32) (param $radiusY f32) (param $rotation f32) (param $largeArc i32) (param $sweep i32) (param $endX f32) (param $endY f32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get $radiusY
    f32.store offset=28
    local.get 8
    local.get $radiusX
    f32.store offset=24
    local.get 8
    local.get $endY
    f32.store offset=20
    local.get 8
    local.get $endX
    f32.store offset=16
    local.get 8
    local.get 8
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 8
    local.get 8
    i64.load offset=16 align=4
    i64.store
    local.get $builder
    local.get 8
    i32.const 8
    i32.add
    local.get $rotation
    local.get $largeArc
    i32.eqz
    local.get $sweep
    i32.const 0
    i32.ne
    local.get 8
    call $fn_3486
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
