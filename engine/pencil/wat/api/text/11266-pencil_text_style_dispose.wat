  ;; Function 11266
  ;; Exports: Cj = pencil_text_style_dispose
  (func $pencil_text_style_dispose (type 0) (param $text_style i32)
    local.get $text_style
    if  ;; label = @1
      local.get $text_style
      call $fn_394
      call $free
    end)
