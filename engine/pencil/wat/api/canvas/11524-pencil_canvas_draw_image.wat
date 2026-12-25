  ;; Function 11524
  ;; Exports: kf = pencil_canvas_draw_image
  (func $pencil_canvas_draw_image (type 158) (param $canvas i32) (param $image i32) (param $left f32) (param $top f32) (param $filterMode i32) (param $mipmapMode i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get $mipmapMode
    i32.store offset=28
    local.get 7
    local.get $filterMode
    i32.store offset=24
    local.get 7
    i64.const 0
    i64.store offset=16 align=4
    local.get 7
    i32.const 0
    i32.store8 offset=12
    local.get 7
    i32.const 0
    i32.store offset=8
    local.get $canvas
    local.get $image
    local.get $left
    local.get $top
    local.get 7
    i32.const 8
    i32.add
    local.get $paint
    call $fn_624
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
