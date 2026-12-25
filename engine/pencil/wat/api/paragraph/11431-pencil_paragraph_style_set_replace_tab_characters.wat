  ;; Function 11431
  ;; Exports: Lg = pencil_paragraph_style_set_replace_tab_characters
  (func $pencil_paragraph_style_set_replace_tab_characters (type 2) (param $paragraph_style i32) (param $replace_tab_characters i32)
    local.get $paragraph_style
    local.get $replace_tab_characters
    i32.const 0
    i32.ne
    i32.store8 offset=345)
