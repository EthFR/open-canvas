  ;; Function 11618
  ;; Exports: ed = pencil_canvas_draw_path
  (func $pencil_canvas_draw_path (type 4) (param $canvas i32) (param $path i32) (param $paint i32)
    local.get $canvas
    local.get $path
    local.get $paint
    local.get $canvas
    i32.load
    i32.load offset=116
    call_indirect (type 4))
