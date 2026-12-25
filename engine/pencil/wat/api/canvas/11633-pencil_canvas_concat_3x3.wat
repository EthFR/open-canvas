  ;; Function 11633
  ;; Exports: ud = pencil_canvas_concat_3x3
  (func $pencil_canvas_concat_3x3 (type 2) (param $canvas i32) (param $matrix i32)
    (local i32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get $matrix
    f32.load offset=32
    local.set 3
    local.get 2
    local.get $matrix
    v128.load align=4
    v128.store
    local.get $matrix
    v128.load offset=16 align=4
    local.set 4
    local.get 2
    i32.const 128
    i32.store offset=36
    local.get 2
    local.get 3
    f32.store offset=32
    local.get 2
    local.get 4
    v128.store offset=16
    local.get $canvas
    local.get 2
    call $canvas_concat_matrix_469
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
