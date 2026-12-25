  ;; Function 11563
  ;; Public source: SkFont::setEmbeddedBitmaps(bool) | src/core/SkFont.cpp | match: exact
  ;; Exports: je = pencil_font_set_embedded_bitmaps
  (func $pencil_font_set_embedded_bitmaps (type 2) (param $font i32) (param $embedded_bitmaps i32)
    local.get $font
    local.get $font
    i32.load8_u offset=16
    i32.const 253
    i32.and
    i32.const 2
    i32.const 0
    local.get $embedded_bitmaps
    select
    i32.or
    i32.store8 offset=16)
