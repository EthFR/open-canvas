  ;; Function 11521
  ;; Exports: pf = pencil_canvas_draw_image_nine
  (func $pencil_canvas_draw_image_nine (type 272) (param $canvas i32) (param $image i32) (param $centerLeft i32) (param $centerTop i32) (param $centerRight i32) (param $centerBottom i32) (param $dstLeft f32) (param $dstTop f32) (param $dstRight f32) (param $dstBottom f32) (param $filterMode i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    local.get $centerBottom
    i32.store offset=28
    local.get 12
    local.get $centerRight
    i32.store offset=24
    local.get 12
    local.get $centerTop
    i32.store offset=20
    local.get 12
    local.get $centerLeft
    i32.store offset=16
    local.get 12
    local.get $dstBottom
    f32.store offset=12
    local.get 12
    local.get $dstRight
    f32.store offset=8
    local.get 12
    local.get $dstTop
    f32.store offset=4
    local.get 12
    local.get $dstLeft
    f32.store
    local.get $canvas
    local.get $image
    local.get 12
    i32.const 16
    i32.add
    local.get 12
    local.get $filterMode
    local.get $paint
    call $via_canvas_draw_image_nine_5134
    local.get 12
    i32.const 32
    i32.add
    global.set 0)
