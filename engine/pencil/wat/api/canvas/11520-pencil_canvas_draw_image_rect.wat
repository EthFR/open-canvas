  ;; Function 11520
  ;; Exports: lf = pencil_canvas_draw_image_rect
  (func $pencil_canvas_draw_image_rect (type 271) (param $canvas i32) (param $image i32) (param $srcLeft f32) (param $srcTop f32) (param $srcRight f32) (param $srcBottom f32) (param $dstLeft f32) (param $dstTop f32) (param $dstRight f32) (param $dstBottom f32) (param $filterMode i32) (param $mipmapMode i32) (param $fastConstraint i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 14
    global.set 0
    local.get 14
    local.get $mipmapMode
    i32.store offset=60
    local.get 14
    local.get $filterMode
    i32.store offset=56
    local.get 14
    i64.const 0
    i64.store offset=48 align=4
    local.get 14
    i32.const 0
    i32.store8 offset=44
    local.get 14
    i32.const 0
    i32.store offset=40
    local.get 14
    local.get $srcBottom
    f32.store offset=36
    local.get 14
    local.get $srcRight
    f32.store offset=32
    local.get 14
    local.get $srcTop
    f32.store offset=28
    local.get 14
    local.get $srcLeft
    f32.store offset=24
    local.get 14
    local.get $dstBottom
    f32.store offset=20
    local.get 14
    local.get $dstRight
    f32.store offset=16
    local.get 14
    local.get $dstTop
    f32.store offset=12
    local.get 14
    local.get $dstLeft
    f32.store offset=8
    local.get $canvas
    local.get $image
    local.get 14
    i32.const 24
    i32.add
    local.get 14
    i32.const 8
    i32.add
    local.get 14
    i32.const 40
    i32.add
    local.get $paint
    local.get $fastConstraint
    i32.const 0
    i32.ne
    call $fn_1493
    local.get 14
    i32.const -64
    i32.sub
    global.set 0)
