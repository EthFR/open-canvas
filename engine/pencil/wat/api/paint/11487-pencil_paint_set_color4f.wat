  ;; Function 11487
  ;; Exports: xf = pencil_paint_set_color4f
  (func $pencil_paint_set_color4f (type 46) (param $paint i32) (param $red f32) (param $green f32) (param $blue f32) (param $alpha f32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $alpha
    f32.store offset=12
    local.get 5
    local.get $blue
    f32.store offset=8
    local.get 5
    local.get $green
    f32.store offset=4
    local.get 5
    local.get $red
    f32.store
    local.get $paint
    local.get 5
    i32.const 0
    call $fn_686
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
