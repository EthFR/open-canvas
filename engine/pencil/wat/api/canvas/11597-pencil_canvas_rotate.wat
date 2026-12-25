  ;; Function 11597
  ;; Exports: sd = pencil_canvas_rotate
  (func $pencil_canvas_rotate (type 88) (param $canvas i32) (param $degrees f32) (param $pivotX f32) (param $pivotY f32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 69784829952
    i64.store offset=32
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 4
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 4
    local.get $degrees
    local.get $pivotX
    local.get $pivotY
    call $set_rotation_matrix_5545
    local.get $canvas
    local.get 4
    call $canvas_concat_matrix_469
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
