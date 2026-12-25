  ;; Function 11425
  ;; Exports: Dg = pencil_paragraph_style_set_text_style
  (func $pencil_paragraph_style_set_text_style (type 2) (param $paragraph_style i32) (param $text_style i32)
    local.get $paragraph_style
    i32.const 32
    i32.add
    local.get $text_style
    call $via_paragraph_style_set_text_style_1659)
