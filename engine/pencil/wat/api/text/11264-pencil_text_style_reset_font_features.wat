  ;; Function 11264
  ;; Exports: Xj = pencil_text_style_reset_font_features
  (func $pencil_text_style_reset_font_features (type 0) (param $text_style i32)
    (local i32 i32)
    local.get $text_style
    i32.load offset=228
    local.tee 1
    local.get $text_style
    i32.load offset=232
    local.tee 2
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.const 8
        i32.sub
        call $fn_209
        local.tee 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get $text_style
    local.get 1
    i32.store offset=232)
