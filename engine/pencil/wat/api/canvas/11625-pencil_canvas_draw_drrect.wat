  ;; Function 11625
  ;; Exports: Dd = pencil_canvas_draw_drrect
  (func $pencil_canvas_draw_drrect (type 6) (param $canvas i32) (param $outerRect i32) (param $innerRect i32) (param $paint i32)
    (local i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $outerRect
    v128.load offset=16 align=4
    v128.store
    local.get 4
    local.get $outerRect
    v128.load offset=32 align=4
    v128.store offset=16
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=72 align=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=8
    local.get 4
    i32.const 0
    i32.store offset=104
    local.get 4
    local.get $outerRect
    v128.load align=4
    v128.store offset=128
    local.get 4
    i32.const 56
    i32.add
    local.tee $outerRect
    local.get 4
    i32.const 128
    i32.add
    local.tee 5
    local.get 4
    call $fn_982
    local.get 4
    local.get $innerRect
    v128.load offset=16 align=4
    v128.store offset=128
    local.get 4
    local.get $innerRect
    v128.load offset=32 align=4
    v128.store offset=144
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 4
    i32.const 0
    i32.store offset=48
    local.get 4
    local.get $innerRect
    v128.load align=4
    v128.store offset=112
    local.get 4
    local.get 4
    i32.const 112
    i32.add
    local.get 5
    call $fn_982
    local.get $canvas
    local.get $outerRect
    local.get 4
    local.get $paint
    call $fn_3297
    local.get 4
    i32.const 160
    i32.add
    global.set 0)
