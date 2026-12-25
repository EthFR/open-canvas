  ;; Function 11588
  ;; Exports: Rd = pencil_canvas_draw_paragraph
  (func $pencil_canvas_draw_paragraph (type 30) (param $canvas i32) (param $paragraph i32) (param $x f32) (param $y f32)
    local.get $paragraph
    local.get $canvas
    local.get $x
    local.get $y
    local.get $paragraph
    i32.load
    i32.load offset=12
    call_indirect (type 30))
