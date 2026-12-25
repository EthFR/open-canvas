  ;; Function 11253
  ;; Exports: Kj = pencil_text_style_set_font_style
  (func $pencil_text_style_set_font_style (type 6) (param $textStyle i32) (param $weight i32) (param $width i32) (param $slant i32)
    local.get $textStyle
    i32.const 9
    i32.const 1
    local.get $width
    local.get $width
    i32.const 1
    i32.le_s
    select
    local.tee $textStyle
    local.get $textStyle
    i32.const 9
    i32.ge_s
    select
    i32.const 16
    i32.shl
    i32.const 1000
    local.get $weight
    i32.const 0
    local.get $weight
    i32.const 0
    i32.gt_s
    select
    local.tee $textStyle
    local.get $textStyle
    i32.const 1000
    i32.ge_s
    select
    i32.or
    i32.const 2
    local.get $slant
    i32.const 255
    i32.and
    local.tee $textStyle
    local.get $textStyle
    i32.const 2
    i32.ge_u
    select
    i32.const 24
    i32.shl
    i32.or
    i32.store offset=20)
