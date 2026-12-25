  ;; Function 11623
  ;; Exports: gd = pencil_canvas_draw_line
  (func $pencil_canvas_draw_line (type 69) (param $canvas i32) (param $x0 f32) (param $y0 f32) (param $x1 f32) (param $y1 f32) (param $paint i32)
    local.get $canvas
    local.get $x0
    local.get $y0
    local.get $x1
    local.get $y1
    local.get $paint
    call $canvas_dispatch_line_5131)
