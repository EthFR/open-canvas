  ;; Function 11614
  ;; Exports: fd = pencil_canvas_draw_rrect
  (func $pencil_canvas_draw_rrect (type 4) (param $canvas i32) (param $roundedRect i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get $roundedRect
    v128.load offset=16 align=4
    v128.store offset=80
    local.get 3
    local.get $roundedRect
    v128.load offset=32 align=4
    v128.store offset=96
    local.get 3
    i32.const 0
    i32.store offset=72
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 3
    local.get $roundedRect
    v128.load align=4
    v128.store
    local.get 3
    i32.const 24
    i32.add
    local.tee $roundedRect
    local.get 3
    local.get 3
    i32.const 80
    i32.add
    call $fn_982
    local.get $canvas
    local.get $roundedRect
    local.get $paint
    local.get $canvas
    i32.load
    i32.load offset=100
    call_indirect (type 4)
    local.get 3
    i32.const 112
    i32.add
    global.set 0)
