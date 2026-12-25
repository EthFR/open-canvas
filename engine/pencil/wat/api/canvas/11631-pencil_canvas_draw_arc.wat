  ;; Function 11631
  ;; Exports: Cd = pencil_canvas_draw_arc
  (func $pencil_canvas_draw_arc (type 44) (param $canvas i32) (param $bounds i32) (param $startAngle f32) (param $sweepAngle f32) (param $useCenter i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get $bounds
    v128.load align=4
    v128.store
    local.get $canvas
    local.get 6
    local.get $startAngle
    local.get $sweepAngle
    local.get $useCenter
    i32.const 0
    i32.ne
    local.get $paint
    call $canvas_dispatch_nonempty_arc_3292
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
