  ;; Function 11522
  ;; Exports: mf = pencil_canvas_draw_image_cubic
  (func $pencil_canvas_draw_image_cubic (type 75) (param $canvas i32) (param $image i32) (param $left f32) (param $top f32) (param $cubicB f32) (param $cubicC f32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i64.const 0
    i64.store offset=24 align=4
    local.get 7
    local.get $cubicC
    f32.store offset=20
    local.get 7
    local.get $cubicB
    f32.store offset=16
    local.get 7
    i32.const 1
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
