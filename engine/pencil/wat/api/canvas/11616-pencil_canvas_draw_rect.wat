  ;; Function 11616
  ;; Exports: ad = pencil_canvas_draw_rect
  (func $pencil_canvas_draw_rect (type 69) (param $canvas i32) (param $left f32) (param $top f32) (param $right f32) (param $bottom f32) (param $paint i32)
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
    call $canvas_sort_rect_and_dispatch_559
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
