  ;; Function 11605
  ;; Exports: Fd = pencil_canvas_get_total_matrix
  (func $pencil_canvas_get_total_matrix (type 2) (param $canvas i32) (param $matrixOut i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get $canvas
    call $fn_2478
    local.get $matrixOut
    local.get 2
    v128.load
    v128.store align=4
    local.get $matrixOut
    local.get 2
    v128.load offset=16
    v128.store offset=16 align=4
    local.get $matrixOut
    local.get 2
    f32.load offset=32
    f32.store offset=32
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
