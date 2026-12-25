  ;; Function 11595
  ;; Exports: ld = pencil_canvas_save_layer
  (func $pencil_canvas_save_layer (type 274) (param $canvas i32) (param $left f32) (param $top f32) (param $right f32) (param $bottom f32) (param $paint i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get $bottom
    f32.store offset=12
    local.get 6
    local.get $right
    f32.store offset=8
    local.get 6
    local.get $top
    f32.store offset=4
    local.get 6
    local.get $left
    f32.store
    local.get $canvas
    local.get 6
    local.get $paint
    call $fn_1344
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
