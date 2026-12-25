  ;; Function 11247
  ;; Exports: Hj = pencil_text_style_set_letter_spacing
  (func $pencil_text_style_set_letter_spacing (type 20) (param $text_style i32) (param $letter_spacing f32)
    local.get $text_style
    local.get $letter_spacing
    f32.store offset=72)
