  ;; Function 11627
  ;; Exports: id = pencil_canvas_draw_color4f
  (func $pencil_canvas_draw_color4f (type 69) (param $canvas i32) (param $red f32) (param $green f32) (param $blue f32) (param $alpha f32) (param $blendMode i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get $alpha
    f32.store offset=12
    local.get 6
    local.get $blue
    f32.store offset=8
    local.get 6
    local.get $green
    f32.store offset=4
    local.get 6
    local.get $red
    f32.store
    local.get $canvas
    local.get 6
    local.get $blendMode
    call $fn_907
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
