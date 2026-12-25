  ;; Function 11453
  ;; Exports: Zf = pencil_paragraph_paint
  (func $pencil_paragraph_paint (type 30) (param $paragraph i32) (param $canvas i32) (param $originX f32) (param $originY f32)
    local.get $paragraph
    local.get $canvas
    local.get $originX
    local.get $originY
    local.get $paragraph
    i32.load
    i32.load offset=12
    call_indirect (type 30))
