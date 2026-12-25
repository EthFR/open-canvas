  ;; Function 11249
  ;; Exports: Nj = pencil_text_style_set_half_leading
  (func $pencil_text_style_set_half_leading (type 2) (param $text_style i32) (param $half_leading i32)
    local.get $text_style
    local.get $half_leading
    i32.const 0
    i32.ne
    i32.store8 offset=64)
