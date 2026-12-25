  ;; Function 11562
  ;; Exports: ke = pencil_font_set_force_auto_hinting
  (func $pencil_font_set_force_auto_hinting (type 2) (param $font i32) (param $force_auto_hinting i32)
    local.get $font
    local.get $font
    i32.load8_u offset=16
    i32.const 254
    i32.and
    local.get $force_auto_hinting
    i32.const 0
    i32.ne
    i32.or
    i32.store8 offset=16)
