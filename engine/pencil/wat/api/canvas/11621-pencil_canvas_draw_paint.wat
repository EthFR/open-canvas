  ;; Function 11621
  ;; Exports: hd = pencil_canvas_draw_paint
  (func $pencil_canvas_draw_paint (type 2) (param $canvas i32) (param $paint i32)
    local.get $canvas
    local.get $paint
    local.get $canvas
    i32.load
    i32.load offset=88
    call_indirect (type 2))
