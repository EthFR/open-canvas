  ;; Function 11248
  ;; Exports: Jj = pencil_text_style_set_height
  (func $pencil_text_style_set_height (type 20) (param $text_style i32) (param $height f32)
    local.get $text_style
    i32.const 1
    i32.store8 offset=56
    local.get $text_style
    local.get $height
    f32.store offset=52)
