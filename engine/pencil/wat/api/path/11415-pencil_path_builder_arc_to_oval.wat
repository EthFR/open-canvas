  ;; Function 11415
  ;; Exports: ch = pencil_path_builder_arc_to_oval
  (func $pencil_path_builder_arc_to_oval (type 50) (param $builder i32) (param $bounds i32) (param $startAngle f32) (param $sweepAngle f32) (param $forceMove i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $bounds
    v128.load align=4
    v128.store
    local.get $builder
    local.get 5
    local.get $startAngle
    local.get $sweepAngle
    local.get $forceMove
    i32.const 0
    i32.ne
    call $fn_1046
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
