  ;; Function 11556
  ;; Public source: SkFont::setSubpixel(bool) | src/core/SkFont.cpp | match: exact
  ;; Exports: ie = pencil_font_set_subpixel
  (func $pencil_font_set_subpixel (type 2) (param $font i32) (param $subpixel i32)
    local.get $font
    local.get $font
    i32.load8_u offset=16
    i32.const 251
    i32.and
    i32.const 4
    i32.const 0
    local.get $subpixel
    select
    i32.or
    i32.store8 offset=16)
