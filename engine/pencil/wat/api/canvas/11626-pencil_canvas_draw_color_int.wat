  ;; Function 11626
  ;; Exports: jd = pencil_canvas_draw_color_int
  (func $pencil_canvas_draw_color_int (type 4) (param $canvas i32) (param $packedColor i32) (param $blendMode i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get $packedColor
    call $fn_537
    local.get $canvas
    local.get 3
    local.get $blendMode
    call $fn_907
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
