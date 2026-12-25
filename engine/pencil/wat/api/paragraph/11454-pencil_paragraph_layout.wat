  ;; Function 11454
  ;; Exports: Yf = pencil_paragraph_layout
  (func $pencil_paragraph_layout (type 20) (param $paragraph i32) (param $width f32)
    local.get $paragraph
    local.get $width
    local.get $paragraph
    i32.load
    i32.load offset=8
    call_indirect (type 20))
