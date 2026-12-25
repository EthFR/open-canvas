  ;; Function 11246
  ;; Exports: Tj = pencil_text_style_set_locale
  (func $pencil_text_style_set_locale (type 4) (param $textStyle i32) (param $utf8 i32) (param $byteLength i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get $textStyle
    i32.const 68
    i32.add
    local.get 3
    i32.const 12
    i32.add
    local.get $utf8
    local.get $byteLength
    call $fn_592
    local.tee $textStyle
    call $fn_550
    local.get $textStyle
    call $fn_209
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
